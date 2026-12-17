namespace ServiceDesk.Core;

/// <summary>Статусы заявки ИТ-службы школы.</summary>
public enum Status
{
    New,
    InProgress,
    Waiting,
    Resolved,
    Closed,
    Cancelled
}

/// <summary>Правила допустимых переходов заявки между статусами.</summary>
public static class Rules
{
    public static bool CanMove(Status current, Status next)
    {
        if (!Enum.IsDefined(current) || !Enum.IsDefined(next))
            return false;

        return (current, next) switch
        {
            (Status.New, Status.InProgress) => true,
            (Status.New, Status.Cancelled) => true,

            (Status.InProgress, Status.Waiting) => true,
            (Status.InProgress, Status.Resolved) => true,
            (Status.InProgress, Status.Cancelled) => true,

            (Status.Waiting, Status.InProgress) => true,
            (Status.Waiting, Status.Cancelled) => true,

            (Status.Resolved, Status.Closed) => true,

            _ => false
        };
    }
}
