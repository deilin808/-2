$ErrorActionPreference = "Stop"
$project = Join-Path $PSScriptRoot "ServiceDesk.sln"
$out = Join-Path $PSScriptRoot "coverage-results"
New-Item -ItemType Directory -Force -Path $out | Out-Null
dotnet restore $project
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
dotnet test $project --configuration Release --collect:"XPlat Code Coverage" --results-directory $out --logger "console;verbosity=normal"
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
$report = Get-ChildItem $out -Recurse -Filter "coverage.cobertura.xml" | Select-Object -First 1
if (-not $report) { throw "Файл coverage.cobertura.xml не найден. Проверьте вывод dotnet test." }
Write-Host "Cobertura XML: $($report.FullName)"
if (Get-Command reportgenerator -ErrorAction SilentlyContinue) {
  reportgenerator "-reports:$($report.FullName)" "-targetdir:$(Join-Path $PSScriptRoot 'coverage-report')" "-reporttypes:Html;TextSummary"
  Write-Host "HTML-отчёт: $(Join-Path $PSScriptRoot 'coverage-report/index.html')"
} else {
  Write-Host "Для HTML установите ReportGenerator: dotnet tool install -g dotnet-reportgenerator-globaltool"
  Write-Host "Затем выполните: reportgenerator `"-reports:$($report.FullName)`" `"-targetdir:coverage-report`" `"-reporttypes:Html;TextSummary`""
}
