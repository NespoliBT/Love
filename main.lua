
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

    for i, upgradeInfo in ipairs(upgradesInfo) do
        upgrade = Upgrade(((i- 1)* 110) + 50, 50, upgradeInfo.description, upgradeInfo.cost, upgradeInfo.func)
        table.insert(upgrades, upgrade)
    end

    points = Point(0, 20)
    hole = Hole(600, 400, 200, 200)
    terrain = Terrain(0, love.graphics.getHeight() - 200, love.graphics.getWidth(), 200)
end

function love.mousepressed(x, y, button, istouch, presses)
    if button == 1 and y < hole.y and x > hole.x + 10 and x < hole.x + hole.width then
        local hope = Hope(x, y)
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
end

function love.update(dt)
    tick.update(dt)
    points:update(dt)
    for i, hope in ipairs(hopes) do
        hope:update(dt)
    end

    for i, upgrade in ipairs(upgrades) do
        upgrade:update(points, dt)
    end

    hole:update(points, hopes)
end

function love.draw()
    points:draw()
    terrain:draw()
    hole:draw()
    for i, upgrade in ipairs(upgrades) do
        upgrade:draw()
    end
    for i, hope in ipairs(hopes) do
        hope:draw()
    end
end
