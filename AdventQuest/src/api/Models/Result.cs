using System.ComponentModel.DataAnnotations.Schema;

namespace AdventApi.Models
{
    public class Result
    {
        [Column("game_id")]
        public required int GameId { get; set; }
        [Column("display_name")]
        public required string DisplayName { get; set; }
        public required string Email { get; set; }
        public required string Answer { get; set; }
        [Column("submitted_at")]
        public required DateTime SubmittedAt { get; set; }
        [Column("quesion_date")]
        public required DateTime QuestionDate { get; set; }
        public required string Options { get; set; }
        [Column("correct_answer")]
        public required string CorrectAnswer { get; set; }
    }
}
