using FlutterServer.Hubs;
using FlutterServer.Models;
using Microsoft.AspNetCore.Http.HttpResults;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.SignalR;


namespace FlutterServer.Controllers;
[ApiController] 
[Route("posts")] 
public class PostsController: ControllerBase
{
    private static readonly List<Post> _posts = new();
    private static int _nextId = (int)DateTimeOffset.UtcNow.ToUnixTimeSeconds();
    
    private readonly IHubContext<PostHub> _hubContext;

    public PostsController(IHubContext<PostHub> hubContext)
    {
        _hubContext = hubContext;
    }
    
    // GET /posts
    [HttpGet]
    public IActionResult GetAll()
    {
        return Ok(_posts);
    }
    
    //POST /posts/create
    [HttpPost("/post")]
    public async Task<IActionResult> Create([FromBody] Post newPost)
    {
        newPost.Id = (int)DateTimeOffset.UtcNow.ToUnixTimeSeconds();;
        _posts.Add(newPost);
        await _hubContext.Clients.All.SendAsync("Post_Created", newPost);
        return Ok(newPost);
    }
    
    //DELETE /post/{id}
    [HttpDelete("/post/{id}")]
    public async Task<IActionResult> Delete(int id)
    {
        var post = _posts.FirstOrDefault(p => p.Id == id);
        if (post == null)
        {
            return NotFound();
        }
        _posts.Remove(post);
        await _hubContext.Clients.All.SendAsync("Post_Deleted", new {id = id});
        return Ok(new{success = true});
    }
    
    //PUT /post/{id}
    [HttpPut("/post/{id}")]
    public async Task<IActionResult> Update(int id, [FromBody] Post updatedPost)
    {
        var index = _posts.FindIndex(p => p.Id == id);
        
        if(index == -1) return NotFound();
        
        updatedPost.Id = id;
        _posts[index] = updatedPost;
        
        await _hubContext.Clients.All.SendAsync("Post_Updated", updatedPost);
        
        return Ok(new{success = true});
    }
    
    
    //UPLOAD
    [HttpPost("/upload")]
    public async Task<IActionResult> Upload(IFormFile file)
    {
        if (file == null || file.Length == 0)
        {
            return BadRequest("No file uploaded");
        }
        
        var folderPath = Path.Combine(Directory.GetCurrentDirectory(), "wwwroot", "images");
        Directory.CreateDirectory(folderPath);
        
        var fileName = Guid.NewGuid().ToString() + "_" + Path.GetExtension(file.FileName);
        var filePath = Path.Combine(folderPath, fileName);

        using (var stream = new FileStream(filePath, FileMode.Create))
        {
            await file.CopyToAsync(stream);
        }

        var url = $"{Request.Scheme}://{Request.Host}/images/{fileName}";

        return Ok(new { url = url });

    }
}