Hope = Object:extend()

function Hope:new(x, y)
    self.x = x
    self.y = y
    self.radius = 10
end

function Hope:update(dt)
    self.y = self.y + (dt * 100)
end

function Hope:draw()
    love.graphics.setColor(1, 1, 1)
    love.graphics.circle("fill", self.x, self.y, self.radius)
end
