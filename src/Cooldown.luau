--!strict
local Cooldown = {}
function Cooldown.new(duration: number, clock: (() -> number)?)
 assert(duration >= 0 and duration < math.huge)
 local now = clock or os.clock
 local deadlines: {[string]: number} = {}
 local api = {}
 function api.remaining(key: string): number
  return math.max(0,(deadlines[key] or -math.huge)-now())
 end
 function api.tryStart(key: string): boolean
  local t = now()
  if t < (deadlines[key] or -math.huge) then return false end
  deadlines[key] = t+duration
  return true
 end
 function api.clear(key: string) deadlines[key] = nil end
 return api
end
return Cooldown
