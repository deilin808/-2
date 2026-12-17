#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p coverage-results
dotnet restore ServiceDesk.sln
dotnet test ServiceDesk.sln --configuration Release --collect:"XPlat Code Coverage" --results-directory coverage-results --logger "console;verbosity=normal"
report="$(find coverage-results -name coverage.cobertura.xml -print -quit)"
if [[ -z "$report" ]]; then echo "Не найден coverage.cobertura.xml" >&2; exit 1; fi
echo "Cobertura XML: $report"
if command -v reportgenerator >/dev/null 2>&1; then
  reportgenerator "-reports:$report" "-targetdir:coverage-report" "-reporttypes:Html;TextSummary"
  echo "HTML-отчёт: coverage-report/index.html"
else
  echo "Для HTML установите: dotnet tool install -g dotnet-reportgenerator-globaltool"
fi
