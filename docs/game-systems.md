# Game systems

Copy Inventory and Cooldown into server-side ModuleScripts. Inventory.new(capacity) creates an in-memory inventory measured in total item units. add and remove return false without modifying state if capacity or stock is insufficient. snapshot returns a defensive copy. Persist snapshots separately using a validated DataStore integration; this module does not save data.

Cooldown.new(seconds) creates a keyed action cooldown. tryStart returns true only when the key is ready. Use server-controlled keys and clear player-specific keys on disconnect.

Both modules are independent of Roblox services and can be tested using the standalone Luau CLI. Never trust item identifiers or quantities received from clients without server-side validation.
