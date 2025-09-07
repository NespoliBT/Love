Terrain = Object:extend()

function Terrain:new(x, y, width, height)
    self.x = x
    self.y = y
    self.width = width
    self.height = height
end

function Terrain:draw()
    love.graphics.setColor(1, 1, 1)
    love.graphics.rectangle("fill", self.x, self.y, self.width, self.height)
end
