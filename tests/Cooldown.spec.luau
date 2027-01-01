local Cooldown = require("../src/Cooldown")
local t=0
local cd=Cooldown.new(3,function() return t end)
assert(cd.tryStart("a"))
assert(not cd.tryStart("a"))
assert(cd.tryStart("b"))
t=2
assert(cd.remaining("a")==1)
t=3
assert(cd.tryStart("a"))
cd.clear("a")
assert(cd.tryStart("a"))
print("Cooldown tests passed")
