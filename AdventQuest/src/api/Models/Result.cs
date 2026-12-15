using System.ComponentModel.DataAnnotations.Schema;

namespace AdventApi.Models
{
    public class Result
    {
        [Column("game_id")]
        public int GameId { get; set; }
        [Column("registration_id")]
        public int RegistrationId { get; set; }
        [Column("question_id")]
        public int QuestionId { get; set; }
        [Column("answer_id")]
        public int AnswerId { get; set; }

        [ForeignKey(nameof(QuestionId))]
        public required Question Question { get; set; }

        [ForeignKey(nameof(AnswerId))]
        public required Answer Answer { get; set; }

        [ForeignKey(nameof(GameId))]
        public required Game Game { get; set; }

        [ForeignKey(nameof(RegistrationId))]
        public required Registration Registration { get; set; }

        public TimeSpan TimeTaken => Answer.SubmittedAt - Question.QuestionDate.Date.AddHours(Game.PublishQuestion);

        public double Score
        {
            get {
                var start = Question.QuestionDate.Date.AddHours(Game.PublishQuestion);
                var timeRatio = (Answer.SubmittedAt - start) / new TimeSpan(Game.DeadlineDelay, 0, 0);
                if (Answer.AnswerText == Question.CorrectAnswer || Answer.AdminEvaluation)
                {
                    return 1 + timeRatio;
                }
                return 0.0;
            }
        }
    }
}
