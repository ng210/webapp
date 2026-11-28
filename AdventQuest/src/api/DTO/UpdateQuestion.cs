namespace AdventApi.DTO
{
    public class UpdateQuestion
    {
        public required int Id { get; set; }
        public required string QuestionDate { get; set; }
        public required string Answer { get; set; }
    }
}
