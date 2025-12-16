using AutoMapper;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.EntityFrameworkCore;
using Microsoft.IdentityModel.Tokens;
using System.Text;
using WebsiteDatabase.Application.Services;
using WebsiteDatabase.Domain.Interfaces;
using WebsiteDatabase.Domain.Interfaces.Auth;
using WebsiteDatabase.Domain.Interfaces.EntitiesInterfaces;
using WebsiteDatabase.Domain.Interfaces.RepositoryInterfaces;
using WebsiteDatabase.Domain.Interfaces.Tokens;
using WebsiteDatabase.Infastracture.JwtService;
using WebsiteDatabase.Infastracture.Persistence.DatabaseContext;
using WebsiteDatabase.Infastracture.Persistence.DatabaseRecover;
using WebsiteDatabase.Infastracture.Repositories;
using WebsiteDatabase.Infastracture.SettingsService;
using WebsiteDatabase.Infastructure.Repositories;

var builder = WebApplication.CreateBuilder(args);

var service = builder.Services;
var configuration = builder.Configuration;

service.Configure<JwtOptions>(
    builder.Configuration.GetSection("JwtOptions"));

var jwtOptions = builder.Configuration.GetSection("JwtOptions").Get<JwtOptions>();

service.AddAuthentication(JwtBearerDefaults.AuthenticationScheme)
    .AddJwtBearer(options =>
    {
        options.TokenValidationParameters = new TokenValidationParameters
        {
            ValidateIssuer = false,
            ValidateAudience = false,
            ValidateLifetime = true,
            ValidateIssuerSigningKey = true,
            IssuerSigningKey = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(jwtOptions.SecretKey))
        };
    });

service.AddControllers();
service.AddEndpointsApiExplorer();
//service.AddSwaggerGen();

service.AddDbContext<ApplicationDBContext>(
    options => options.UseNpgsql(configuration.GetConnectionString("DbConnection")));

service.AddScoped<IJwtProvider, JwtProvider>();
service.AddScoped<IUserRepository, UserRepository>();
service.AddScoped<IPasswordHasher, PasswordHasher>();

service.AddScoped<UserService>();

builder.Services.AddScoped<SettingsService>();
builder.Services.AddScoped<DatabaseService>();

service.AddScoped<IProductionRepository, ProductionRepository>();
service.AddScoped<ProductionService>();

service.AddScoped<ReportRepository>();

service.AddScoped<ISupplierRepository, SupplierRepository>();
service.AddScoped<SupplierService>();

service.AddScoped<IProductRepository, ProductRepository>();
service.AddScoped<ProductService>();

service.AddScoped<ICustomerRepository, CustomerRepository>();
service.AddScoped<CustomerService>();

service.AddScoped<IManagerRepository, ManagerRepository>();
service.AddScoped<ManagerService>();

service.AddScoped<ILogRepository, LogRepository>();
service.AddScoped<LogService>();

service.AddScoped<IOrderRepository, OrderRepository>();
service.AddScoped<OrderService>();

service.AddScoped<ISaleRepository, SaleRepository>();
service.AddScoped<SaleService>();

service.AddScoped<IStockRepository, StockRepository>();
service.AddScoped<StockService>();
//builder.Services.AddSwaggerGen();

service.AddAutoMapper(AppDomain.CurrentDomain.GetAssemblies());

builder.WebHost.UseUrls("http://localhost:7071", "http://192.168.1.7:7071");

builder.Services.AddCors(
    options =>
    {
        options.AddDefaultPolicy(policy =>
        {
            policy.AllowAnyOrigin();
            policy.AllowAnyHeader();
            policy.AllowAnyMethod();
        });
    });


var app = builder.Build();

//if (app.Environment.IsDevelopment())
//{
//    app.UseSwagger();
//    app.UseSwaggerUI();
//}

//app.UseHttpsRedirection();

//app.UseSwagger();
//app.UseSwaggerUI();
app.UseCors();

app.UseAuthentication();
app.UseAuthorization();

app.MapControllers();
app.Run();
