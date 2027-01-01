--!strict
local RateLimiter = {}
function RateLimiter.new(capacity: number, refill: number, clock: (() -> number)?)
 assert(capacity >= 1 and capacity < math.huge and refill > 0 and refill < math.huge)
 local now = clock or os.clock
 local buckets: {[string]: {tokens: number, time: number}} = {}
 local limiter = {}
 function limiter.allow(key: string, cost: number?): boolean
  local amount = cost or 1
  assert(amount > 0 and amount <= capacity)
  local t = now()
  local b = buckets[key] or {tokens = capacity, time = t}
  b.tokens = math.min(capacity, b.tokens + math.max(0, t-b.time)*refill)
  b.time = math.max(t,b.time)
  buckets[key] = b
  if b.tokens < amount then return false end
  b.tokens -= amount
  return true
 end
 function limiter.remove(key: string)
  buckets[key] = nil
 end
 return limiter
end
return RateLimiter
