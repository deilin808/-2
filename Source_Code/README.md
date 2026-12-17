# Исходный код учебного проекта

## Требования
- .NET 8 SDK;
- доступ к NuGet для восстановления пакетов.

## Состав
- `ServiceDesk.Core` — библиотека с правилами перехода заявки между статусами (в текущем комплекте реализован класс `Rules`);
- `ServiceDesk.Tests` — четыре тестовых метода xUnit с наборами тестовых данных;
- `ServiceDesk.sln` — решение Visual Studio.

## Обычный запуск тестов
Из каталога `Source_Code` выполните:

```bash
dotnet restore ServiceDesk.sln
dotnet test ServiceDesk.sln --configuration Release
```

## Измерение покрытия C1/C2
В проект тестов добавлен `coverlet.collector`. В Windows запустите `run-coverage.ps1`, в Linux/macOS — `./run-coverage.sh` из этого каталога. Эквивалентная команда:

```bash
dotnet test ServiceDesk.sln --configuration Release --collect:"XPlat Code Coverage" --results-directory coverage-results
```

После выполнения найдите `coverage.cobertura.xml` внутри `coverage-results`. Для HTML-отчёта установите ReportGenerator:

```bash
dotnet tool install -g dotnet-reportgenerator-globaltool
reportgenerator "-reports:coverage-results/**/coverage.cobertura.xml" "-targetdir:coverage-report" "-reporttypes:Html;TextSummary"
```

Откройте `coverage-report/index.html`. В отчёте отдельно проверьте line coverage (C1) и branch coverage (C2) для `ServiceDesk.Core/Rules.cs`. Условие «не менее 70%» считается подтверждённым только по фактическому отчёту; не переносите предполагаемые значения в отчёт о практике.

**Границы проверки:** текущий Core содержит только `Rules.cs`. Полученный процент относится только к этому фактически реализованному классу, а не ко всем запланированным компонентам ядра из проектной документации. Тесты проверяют разрешённые переходы, запрещённые переходы, переход в тот же статус и неопределённые значения перечисления.

**Важно:** в комплекте находится проверяемое ядро и тесты, а не готовое оконное приложение или развёрнутый сервер/API.
