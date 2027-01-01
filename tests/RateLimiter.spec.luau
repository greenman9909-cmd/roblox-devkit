local RateLimiter = require("../src/RateLimiter")
local t = 0
local limiter = RateLimiter.new(2, 1, function() return t end)
assert(limiter.allow("a"))
assert(limiter.allow("a"))
assert(not limiter.allow("a"))
assert(limiter.allow("b"))
t = 0.5
assert(not limiter.allow("a"))
t = 1
assert(limiter.allow("a"))
limiter.remove("a")
assert(limiter.allow("a", 2))
assert(not limiter.allow("a"))
print("RateLimiter tests passed")
