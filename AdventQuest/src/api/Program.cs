using AdventApi.DTO;
using AdventApi.Models;
using AdventApi.Services;
using GoogleTokenServices;
using Microsoft.AspNetCore.Authorization;
using Microsoft.EntityFrameworkCore;
using Serilog;
using Serilog.Events;
using System.Net;
using System.Net.Http.Headers;
using System.Security.Claims;
using System.Text.Json;
using System.Text.Json.Serialization;

var builder = WebApplication.CreateBuilder(args);
int _gameId = builder.Configuration.GetValue<int>("GameId");

// A két autentikációs szolgáltatás regisztrációja.
GoogleTokenService.AddAuthentication(builder);
ApiTokenService.AddAuthentication(
    builder,
    claims => {
        var result = true;
        // result = result && claims.Any(c => c.Type == "Game" && c.Value == _gameId.ToString());
        return result;
    });

// CORS szabályozás
builder.Services.AddCors(options =>
    options.AddPolicy("Frontend", policy =>
    {
        policy
            .WithOrigins(["https://teszt.hbsz.eu", "http://localhost:5500", "https://localhost:5173"])
            .AllowAnyHeader()
            .AllowAnyMethod();
    }));

// DB context
var connectionString = builder.Configuration.GetConnectionString("adventdb")!;
builder.Services.AddDbContext<Context>(builder => builder.UseMySQL(connectionString));

// Hitelesítés
builder.Services.AddAuthorization();

#region Naplózás
var logDirectory = Path.Combine(
                    builder.Environment.ContentRootPath,
                    builder.Configuration["SeriLog:Path"] ?? "logs");
if (!Directory.Exists(logDirectory))
{
    Directory.CreateDirectory(logDirectory);
}

builder.Host.UseSerilog(
    (context, services, configuration) =>
    {
        var levelConfigs = builder.Configuration.GetSection("Logging:LogLevel");
        foreach (var setting in levelConfigs.GetChildren())
        {
            if (setting.Key == "Default")
            {
                configuration.MinimumLevel.Is(Enum.Parse<LogEventLevel>(setting.Value!));
            } else
            {
                configuration.MinimumLevel.Override(setting.Key, Enum.Parse<LogEventLevel>(setting.Value!));
            }
            configuration
                .Enrich.FromLogContext()
                .WriteTo.File(
                    Path.Combine(logDirectory, "log-.txt"),
                    rollingInterval: RollingInterval.Day,
                    retainedFileCountLimit: builder.Configuration.GetValue<int?>("SeriLog:FileCountLimit") ?? 30,
                    shared: true,
                    outputTemplate:
                        "{Timestamp:yyyy-MM-dd HH:mm:ss.fff zzz} " +
                        "[{Level:u3}] {SourceContext} " +
                        "{Message:lj}{NewLine}{Exception}");
        }
    });

#endregion

builder.Services.ConfigureHttpJsonOptions(
    options => options.SerializerOptions.ReferenceHandler = ReferenceHandler.IgnoreCycles);

var app = builder.Build();
app.UseCors("Frontend");
app.UseAuthentication();
app.UseAuthorization();
app.UseSerilogRequestLogging();

#region USER
// GET /user/me
app.MapGet(
    "/users/me",
    async (HttpContext httpContext, Context dbContext) =>
    {
        var authId = httpContext.User.FindFirst(ClaimTypes.NameIdentifier)?.Value;
        if (string.IsNullOrWhiteSpace(authId))
        {
            return Results.BadRequest();
        }
        var registration = await RegistrationService.GetRegistration(authId, _gameId, dbContext);
        if (registration == null)
        {
            return Results.NotFound();
        }
        return Results.Ok(registration);
    })
    .RequireAuthorization(new AuthorizeAttribute { AuthenticationSchemes = "ApiToken" });
#endregion

#region LOGIN/LOGOUT
// POST /auth
app.MapPost(
    "/auth",
    async (HttpContext httpContext, ApiTokenService apiTokenService, Context dbContext) =>
    {
        var user = httpContext.User;
        var authId = user.FindFirst(ClaimTypes.NameIdentifier)?.Value;
        if (string.IsNullOrWhiteSpace(authId))
        {
            return Results.BadRequest();
        }
        var registration = await RegistrationService.GetRegistration(authId, _gameId, dbContext);

        if (registration == null)
        {
            var name = user.FindFirst(ClaimTypes.Surname)?.Value;
            var givenName = user.FindFirst(ClaimTypes.GivenName)?.Value;
            var email = user.FindFirst(ClaimTypes.Email)?.Value;

            if (string.IsNullOrWhiteSpace(name) ||
                string.IsNullOrWhiteSpace(givenName) ||
                string.IsNullOrWhiteSpace(email))
            {
                return Results.BadRequest();
            }

            var fullName = $"{name} {givenName}";
            registration = await RegistrationService.CreateRegistration(authId, fullName, email, _gameId, dbContext);
        }

        var token = apiTokenService.CreateToken(
                        httpContext.User,
                        [
                            new Claim("Game", $"{_gameId}"),
                            new Claim(ClaimTypes.Role, $"{registration.Role}")
                        ]);
        return Results.Ok(new
        {
            accessToken = token,
            tokenType = "Bearer"
        });
    })
    .RequireAuthorization(new AuthorizeAttribute { AuthenticationSchemes = "GoogleToken"});

// DELETE /auth
app.MapDelete(
    "/auth",
    (HttpContext context, ApiTokenService apiTokenService) =>
    {
        var authorization = context.Request.Headers.Authorization.ToString();

        if (!AuthenticationHeaderValue.TryParse(authorization, out var header) ||
            !header.Scheme.Equals("Bearer", StringComparison.OrdinalIgnoreCase) ||
            string.IsNullOrWhiteSpace(header.Parameter))
        {
            return Results.Unauthorized();
        }

        apiTokenService.DeleteToken(header.Parameter);

        return Results.NoContent();
    })
    .RequireAuthorization(new AuthorizeAttribute { AuthenticationSchemes = "ApiToken" });
#endregion

#region Questions
// GET /questions
app.MapGet(
    "/cards",
    async (HttpContext httpContext, Context dbContext) =>
    {
        var authId = httpContext.User.FindFirst(ClaimTypes.NameIdentifier)?.Value;
        if (string.IsNullOrWhiteSpace(authId))
        {
           return Results.BadRequest();
        }
        var registration = await RegistrationService.GetRegistration(authId, _gameId, dbContext);
        if (registration == null)
        {
            return Results.NotFound();
        }

        var game = dbContext.Games.FirstOrDefault(g => g.Id == _gameId);
        if (game == null)
        {
            return Results.NotFound();
        }

        var data = await dbContext.Questions
                            .Where(q => q.GameId == _gameId)
                            .OrderBy(q => q.QuestionDate)
                            .Select(q => new
                            {
                                Question = q,
                                Answer = q.Answers
                                    .FirstOrDefault(a => a.RegistrationId == registration.Id)
                            })
                            .ToListAsync();

        var cards = data.Select(d =>
        {
            var date = d.Question.QuestionDate;
            var lockedDate = date.AddHours(game.PublishQuestion);
            var deadlineDate = lockedDate.AddHours(game.DeadlineDelay);
            var correctedDate = deadlineDate.AddHours(game.PublishAnswerDelay);
            var card = new Card
            {
                Date = date.ToString("yyyy.MM.dd"),
                State = "locked"
            };
            var q = d.Question;

            if (DateTime.Now < lockedDate)
            {
                return card;
            }

            card.Id = q.Id;
            card.State = "open";
            card.Image = q.ImagePath;
            card.Type = "select";   //q.QuestionType;
            card.Question = q.QuestionText;
            card.Options = string.Join(';', q.Options);
            if (DateTime.Now >= deadlineDate || d.Answer != null)
            {
                card.Answer = d.Answer?.AnswerText ?? "";
                card.State = "closed";
            }
            if (DateTime.Now > correctedDate)
            {
                card.Correct = q.CorrectAnswer;
            }

            return card;
        });
        return Results.Ok(cards);
    })
    .RequireAuthorization(new AuthorizeAttribute { AuthenticationSchemes = "ApiToken" });

// GET /questions
app.MapPost(
    "/cards",
    async (HttpContext httpContext, Context dbContext, UpdateQuestion update) =>
    {
        var authId = httpContext.User.FindFirst(ClaimTypes.NameIdentifier)?.Value;
        if (string.IsNullOrWhiteSpace(authId))
        {
            return Results.BadRequest();
        }
        var registration = await RegistrationService.GetRegistration(authId, _gameId, dbContext);
        if (registration == null)
        {
            return Results.NotFound("Regisztráció nem található");
        }

        var game = dbContext.Games.FirstOrDefault(g => g.Id == _gameId);
        if (game == null)
        {
            return Results.NotFound("Játék nem található");
        }

        if (update == null || string.IsNullOrWhiteSpace(update.Answer))
        {
            return Results.BadRequest("Hiányzó adatok!");
        }

        var question = dbContext.Questions
                .FirstOrDefault(q => q.GameId == _gameId &&
                        q.Id == update.Id &&
                        q.QuestionDate == DateTime.Parse(update.QuestionDate));
        if (question == null || !question.Options.Contains(update.Answer))
        {
            return Results.BadRequest("Kérdés nem található");
        }

        var date = question.QuestionDate;
        var lockedDate = date.AddHours(game.PublishQuestion);
        var deadlineDate = lockedDate.AddHours(game.DeadlineDelay);

        if (DateTime.Now < lockedDate)
        {
            return Results.BadRequest("Túl korai válasz");
        }

        if (DateTime.Now > deadlineDate)
        {
            return Results.BadRequest("Határidő már lejárt");
        }

        var answer = dbContext.Answers.FirstOrDefault(
                            a => a.QuestionId == question.Id &&
                            a.RegistrationId == registration.Id);

        var status = HttpStatusCode.OK;
        if (answer == null)
        {
            answer = new Answer
            {
                RegistrationId = registration.Id,
                QuestionId = question.Id,
                AnswerText = update.Answer,
                SubmittedAt = DateTime.Now
            };
            status = HttpStatusCode.Created;
            dbContext.Answers.Add(answer);
        } else
        {
            answer.AnswerText = update.Answer;
            answer.SubmittedAt = DateTime.Now;
        }

        await dbContext.SaveChangesAsync();
        return Results.StatusCode((int)status);
    })
    .RequireAuthorization(new AuthorizeAttribute { AuthenticationSchemes = "ApiToken" });

#endregion

#region Results
app.MapGet("/results",
    async (HttpContext httpContext, Context dbContext) =>
    {
        var results =
            await dbContext.Registrations
            .AsNoTracking()
            .Where(r => r.GameId == _gameId)
            .Select(
                r => new
                {
                    r.DisplayName,
                    r.Email,
                    r.Game!.PublishQuestion,
                    r.Game.DeadlineDelay,
                    Answers = r.Answers.Select(
                        a => new
                        {
                            a.Id,
                            a.Question.QuestionText,
                            a.Question.CorrectAnswer,
                            a.AnswerText,
                            a.Question.QuestionDate,
                            a.SubmittedAt,
                            a.AdminEvaluation
                        })
                    .ToList()
                })
            .ToListAsync();
//DisplayName
//Email
//Score
//Answers
//[
//    Question
//    Correct
//    Answer
//    TimeTaken
//    Score
//]


//    r.Registration.Answers.Select(
//a => new
//{
//    a.Question.QuestionDate,
//    a.Question.QuestionText,
//    a.Question.CorrectAnswer,
//    a.AnswerText,
//    a.SubmittedAt,
//    TimeTaken = a.SubmittedAt - a.Question.QuestionDate.Date.AddHours(r.Game.PublishQuestion)


return Results.Ok(results);
    })
    .RequireAuthorization(new AuthorizeAttribute { AuthenticationSchemes = "ApiToken" });

#endregion

#region ErrorTracking
app.MapPost(
    "errortrk",
    (ErrorTrackingRequest request, ILogger<Program> logger) =>
    {
        var formattedDetails = JsonSerializer.Serialize(
            request.Details,
            new JsonSerializerOptions { WriteIndented = true }
        );

        if (request.Type == "Lifecycle")
        {
            logger.LogInformation(
                "Client lifecycle: {Message}. Details: {Details}",
                request.Message,
                formattedDetails
            );
        }
        else
        {
            logger.LogError(
                "Client error: {Type} - {Message}. Details: {Details}",
                request.Type,
                request.Message,
                formattedDetails
            );
        }

        return Results.Ok();
    });
#endregion

try
{
    app.Run();
}
catch (Exception ex)
{
    Log.Fatal(ex, "Az alkalmazás váratlan hibával leállt.");
}
finally
{
    Log.CloseAndFlush();
}
