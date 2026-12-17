using ServiceDesk.Core;
using Xunit;

namespace ServiceDesk.Tests;

public class RulesTests
{
    [Theory]
    [InlineData(Status.New, Status.InProgress)]
    [InlineData(Status.New, Status.Cancelled)]
    [InlineData(Status.InProgress, Status.Waiting)]
    [InlineData(Status.InProgress, Status.Resolved)]
    [InlineData(Status.InProgress, Status.Cancelled)]
    [InlineData(Status.Waiting, Status.InProgress)]
    [InlineData(Status.Waiting, Status.Cancelled)]
    [InlineData(Status.Resolved, Status.Closed)]
    public void AllowsOnlyDocumentedTransitions(Status current, Status next)
        => Assert.True(Rules.CanMove(current, next));

    [Theory]
    [InlineData(Status.New, Status.Resolved)]
    [InlineData(Status.New, Status.Closed)]
    [InlineData(Status.InProgress, Status.New)]
    [InlineData(Status.Waiting, Status.Resolved)]
    [InlineData(Status.Resolved, Status.InProgress)]
    [InlineData(Status.Closed, Status.InProgress)]
    [InlineData(Status.Cancelled, Status.InProgress)]
    public void RejectsForbiddenTransitions(Status current, Status next)
        => Assert.False(Rules.CanMove(current, next));

    [Theory]
    [InlineData(Status.New)]
    [InlineData(Status.InProgress)]
    [InlineData(Status.Waiting)]
    [InlineData(Status.Resolved)]
    [InlineData(Status.Closed)]
    [InlineData(Status.Cancelled)]
    public void RejectsTransitionToSameStatus(Status status)
        => Assert.False(Rules.CanMove(status, status));

    [Fact]
    public void RejectsUndefinedStatusValues()
    {
        Assert.False(Rules.CanMove((Status)999, Status.New));
        Assert.False(Rules.CanMove(Status.New, (Status)999));
    }
}
