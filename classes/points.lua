require "utilities"
Point = Object:extend()

function Point:new(x, y)
    self.x = x
    self.y = y

    self.value = 0
end

function Point:update(dt)
    
end

function Point:draw()
    love.graphics.printf(formatValue(self.value), self.x, self.y, (love.graphics.getWidth() / 2) - 10 , "right", 0, 2)
end

