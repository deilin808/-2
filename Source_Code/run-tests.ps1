$ErrorActionPreference = "Stop"
dotnet restore "$PSScriptRoot/ServiceDesk.sln"
dotnet test "$PSScriptRoot/ServiceDesk.sln" --configuration Release
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
