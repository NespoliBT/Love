require "data/globals"
require "classes/hope"

local autoClickerTimer = 1

function clickerValueUpgrade(points, bought, dt)
    pointsPerClick = 1 + bought
end

function autoClickerUpgrade(points, bought, dt)
    autoClickerTimer = autoClickerTimer + dt * bought
    if autoClickerTimer >= 1 then
        autoClickerTimer = 0
        local hope = Hope(love.math.random(hole.x, love.graphics.getWidth()), -20)
        table.insert(hopes, hope)
    end
end