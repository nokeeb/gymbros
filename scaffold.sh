#!/usr/bin/env bash
set -euo pipefail

dotnet new sln -n GymBros
dotnet new gitignore
printf "\n.env\n" >> .gitignore

dotnet new webapi -n GymBros.Api --use-controllers
dotnet new worker -n GymBros.Worker
dotnet new classlib -n GymBros.Domain
dotnet new classlib -n GymBros.Data
dotnet new classlib -n GymBros.Contracts

rm -f GymBros.Domain/Class1.cs GymBros.Data/Class1.cs GymBros.Contracts/Class1.cs
rm -f GymBros.Api/WeatherForecast.cs GymBros.Api/Controllers/WeatherForecastController.cs GymBros.Api/GymBros.Api.http

dotnet sln add GymBros.Api GymBros.Worker GymBros.Domain GymBros.Data GymBros.Contracts

dotnet add GymBros.Data reference GymBros.Domain
dotnet add GymBros.Api reference GymBros.Data GymBros.Domain GymBros.Contracts
dotnet add GymBros.Worker reference GymBros.Data GymBros.Contracts

dotnet add GymBros.Data package Microsoft.EntityFrameworkCore
dotnet add GymBros.Data package Microsoft.EntityFrameworkCore.SqlServer
dotnet add GymBros.Api package Microsoft.EntityFrameworkCore.Design
dotnet add GymBros.Api package Scalar.AspNetCore

for d in \
  GymBros.Domain/Entities GymBros.Domain/Enums \
  GymBros.Data/Configurations GymBros.Data/Seed \
  GymBros.Api/Controllers GymBros.Api/Middlewares GymBros.Api/Extensions GymBros.Api/Exceptions \
  GymBros.Api/Services/Interfaces GymBros.Api/Services/Implementations \
  GymBros.Api/DTOs/Requests GymBros.Api/DTOs/Responses GymBros.Api/DTOs/SearchObjects; do
  mkdir -p "$d" && touch "$d/.gitkeep"
done

touch .env.example
echo "Done."