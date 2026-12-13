ARG RUNTIME_IMAGE=mcr.microsoft.com/dotnet/aspnet:8.0@sha256:dccacae9e0e103b5d3ba5fbe442dd8d3316b990cd8f2ec9be0a0ec9db0c0e520
ARG SDK_IMAGE=mcr.microsoft.com/dotnet/sdk:8.0@sha256:1b955f179b02df4f0eb5fadedaa898cbe44d620a64aab52eec72c8e91d1355b5

FROM ${SDK_IMAGE} AS build
WORKDIR /src
COPY src/ ./
RUN dotnet publish App.csproj -c Release -o /app/publish --no-self-contained

FROM ${RUNTIME_IMAGE} AS final
WORKDIR /app
ENV ASPNETCORE_URLS=http://+:8080
EXPOSE 8080
COPY --from=build /app/publish .
RUN apt-get update && apt-get upgrade -y && rm -rf /var/lib/apt/lists/*
USER app
ENTRYPOINT ["dotnet", "App.dll"]
