
function love.conf(t)
    t.window.title = "Hopes and dreams crusher 3000"
    t.window.icon = "white.png"
end

function love.load()
    Object = require "lib/classic"
    tick = require "lib/tick"

    require "data/globals"
    require "data/upgradesInfo"
    
    require "classes/upgrade"
    require "classes/points"
    require "classes/hole"
    require "classes/hope"
    require "classes/terrain"
    require "classes/pong"
    require "classes/evilSpawner"

    local upgradeMap = {
        width = 200,
        height = 100,
        padding = 10
    }
    for i, upgradeInfo in ipairs(upgradesInfo) do
        upgrade = Upgrade(
            375,
            375 + (i - 1) * (upgradeMap.height + upgradeMap.padding),
            upgradeInfo.description,
            upgradeInfo.cost,
            upgradeInfo.func,
            upgradeMap.width,
            upgradeMap.height
        )
        
        table.insert(upgrades, upgrade)
    end

    points = Point(20, -10)
    hole = Hole(600, 350, 200, 250)
    terrain = Terrain(0, love.graphics.getHeight() - 250, love.graphics.getWidth(), 250)
    pong = Pong(550, 100, 20, 100)
    evilSpawner = EvilSpawner(1)
end

function love.mousepressed(x, y, button, istouch, presses)
    if button == 1 and y < hole.y and x > hole.x + 10 and x < hole.x + hole.width then
        local hope = Hope(x - 7, y- 7)
        table.insert(hopes, hope)
    end

    for i, upgrade in ipairs(upgrades) do
        if x > upgrade.x and x < upgrade.x + upgrade.width and y > upgrade.y and y < upgrade.y + upgrade.height then
            if points.value >= upgrade.cost then
                points.value = points.value - upgrade.cost
                upgrade.bought = upgrade.bought + 1
                print("Purchased upgrade: " .. upgrade.description)
            else
                print("Not enough points for: " .. upgrade.description)
            end
        end
    end
end

function love.keypressed(key)
    if key == "space" then
        local hope = Hope(love.math.random(hole.x, love.graphics.getWidth()), -20)
        table.insert(hopes, hope)
    end

    if key == "up" then
        pong.direction = -1
    elseif key == "down" then
        pong.direction = 1
    end
end

function love.keyreleased(key)
    if key == "up" or key == "down" then
        pong.direction = 0
    end
end

function love.update(dt)
    tick.update(dt)
    points:update(dt)
    pong:update(dt)
    evilSpawner:update(dt)

    for i, hope in ipairs(hopes) do
        hope:update(dt)
    end

    for i, upgrade in ipairs(upgrades) do
        upgrade:update(points, dt)
    end

    for i, evil in ipairs(evils) do
        evil:update(dt)
    end

    hole:update(points, hopes)
end

function love.draw()
    terrain:draw()
    hole:draw()
    pong:draw()
    for i, upgrade in ipairs(upgrades) do
        upgrade:draw()
    end
    for i, hope in ipairs(hopes) do
        hope:draw()
    end
    for i, evil in ipairs(evils) do
        evil:draw()
    end
    points:draw()
end
