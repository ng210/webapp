using AdventApi.Models;

namespace AdventApi.DTO
{
    public class AnswerResponse
    {
        public required int Id { get; set; }
        public required string Question { get; set; }
        public required string Correct { get; set; }
        public required string Answer { get; set; }
        public required DateTime QuestionDate { get; set; }
        public required DateTime SubmittedAt { get; set; }
        public required bool AdminEvaluation { get; set; }
        public TimeSpan TimeTaken(int startHour, int duration) => (SubmittedAt - QuestionDate.AddHours(startHour)) / duration;
        public int Score() => Answer == Correct || AdminEvaluation ? 1 : 0;
    }
}
