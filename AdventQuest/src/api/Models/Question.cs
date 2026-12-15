using Microsoft.Extensions.Options;
using Org.BouncyCastle.X509;
using System.ComponentModel.DataAnnotations.Schema;
using static System.Runtime.InteropServices.JavaScript.JSType;

namespace AdventApi.Models
{
    public enum QuestionType
    {
        FreeText,
        MultipleChoice
    }

    public class Question
    {
        public int Id { get; set; }
        [Column("game_id")]
        public required int GameId { get; set; }
        [Column("question_date")]
        public required DateTime QuestionDate { get; set; }
        public string? Title { get; set; }
        [Column("image_path")]
        public string? ImagePath { get; set; }
        [Column("question_text")]
        public required string QuestionText { get; set; }
        [Column("question_type")]
        public required string QuestionType { get; set; }
        [Column("options")]
        public string? OptionsText { get; set; }
        public string[] Options => OptionsText?.Split(';').Select(s => s.Trim()).ToArray() ?? [];
        [Column("correct_answer")]
        public required string CorrectKey { get; set; }


        [ForeignKey(nameof(GameId))]
        public Game? Game { get; set; }

        public ICollection<Answer> Answers { get; set; } = [];


        public int CorrectIndex => CorrectKey switch
        {
            "A" or "1" => 0,
            "B" or "2" => 1,
            "C" or "3" => 2,
            "D" or "4" => 3,
            "E" or "5" => 4,
            "F" or "6" => 5,
            _ => -1
        };

        public string CorrectAnswer => Options[CorrectIndex];
    }
}
