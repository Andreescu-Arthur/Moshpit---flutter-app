using FlutterServer.Hubs;

var builder = WebApplication.CreateBuilder(args);


builder.Services.AddControllers();
builder.Services.AddSignalR();

builder.Services.AddCors(options =>
{
    options.AddDefaultPolicy(policy =>
    {
        policy.AllowAnyHeader().
            AllowAnyMethod().
            AllowAnyOrigin();
    });
});

var app = builder.Build();

app.UseCors();
app.UseStaticFiles();
app.UseRouting();
app.MapControllers();
app.MapHub<PostHub>("/PostHub");

app.Run();