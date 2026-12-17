#!/usr/bin/env sh
set -eu
cd "$(dirname "$0")"
dotnet restore ServiceDesk.sln
dotnet test ServiceDesk.sln --configuration Release
