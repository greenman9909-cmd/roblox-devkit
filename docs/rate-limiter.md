# Server-side rate limiting

Copy src/RateLimiter.luau into a ModuleScript named RateLimiter in ServerScriptService.

```luau
local Players = game:GetService("Players")
local limiter = require(game.ServerScriptService.RateLimiter).new(5, 2)
local remote = game.ReplicatedStorage:WaitForChild("Action")
remote.OnServerEvent:Connect(function(player, payload)
    if not limiter.allow(tostring(player.UserId)) then return end
    -- Validate payload and permissions before performing an action.
end)
Players.PlayerRemoving:Connect(function(player)
    limiter.remove(tostring(player.UserId))
end)
```

Capacity is the maximum burst; refill is tokens per second. Keep keys server-controlled and remove them when players leave. Rate limiting does not replace authorization or payload validation.

Run tests from the repository root with the standalone Luau CLI: `luau tests/RateLimiter.spec.luau`.
