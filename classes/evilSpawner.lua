require "classes/evil"
require "data/globals"

EvilSpawner = Object:extend()

function EvilSpawner:new(spawnInterval)
    self.spawnInterval = spawnInterval
    self.timeSinceLastSpawn = 0
end

function EvilSpawner:update(dt)
    evils = evils or {}

    print(#evils)
    self.timeSinceLastSpawn = self.timeSinceLastSpawn + dt
    if self.timeSinceLastSpawn >= self.spawnInterval then
        local evilWidth = 10
        local evilHeight = 10
        local evilSpeed = 100
        local spawnY = math.random(20, 300)
        local newEvil = Evil(-evilWidth, spawnY, evilWidth, evilHeight, evilSpeed, evils)
        table.insert(evils, newEvil)
        self.timeSinceLastSpawn = 0
    end
end