--!strict
local Inventory = {}
function Inventory.new(capacity: number)
 assert(capacity >= 0 and capacity < math.huge and capacity % 1 == 0)
 local items: {[string]: number} = {}
 local total = 0
 local api = {}
 local function validate(id: string, count: number)
  assert(#id > 0 and count > 0 and count < math.huge and count % 1 == 0)
 end
 function api.add(id: string, count: number): boolean
  validate(id,count)
  if count > capacity-total then return false end
  items[id] = (items[id] or 0)+count
  total += count
  return true
 end
 function api.remove(id: string, count: number): boolean
  validate(id,count)
  local existing = items[id] or 0
  if existing < count then return false end
  if existing == count then items[id] = nil else items[id] = existing-count end
  total -= count
  return true
 end
 function api.count(id: string): number return items[id] or 0 end
 function api.size(): number return total end
 function api.snapshot(): {[string]: number} return table.clone(items) end
 return api
end
return Inventory
