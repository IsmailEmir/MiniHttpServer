FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src

COPY . .

RUN dotnet publish MiniHttpServer/MiniHttpServer.csproj \
    -c Release \
    -o /app/publish \
    -p:EnableSourceControlManagerQueries=false \
    -p:EnableSourceLink=false

FROM mcr.microsoft.com/dotnet/runtime:10.0 AS final
WORKDIR /app

COPY --from=build /app/publish .
COPY MiniHttpServer/settings.docker.json /app/settings.json

EXPOSE 8080

ENTRYPOINT ["dotnet", "MiniHttpServer.dll"]
