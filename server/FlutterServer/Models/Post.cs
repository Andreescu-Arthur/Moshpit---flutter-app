namespace FlutterServer.Models;

public class Post
{
    public int Id { get; set; }
    
    public string? Name { get; set; }
    
    public string? ProfilePicture { get; set; }
    
    public string? PostPicture { get; set; }
    
    public string? Description { get; set; }
}