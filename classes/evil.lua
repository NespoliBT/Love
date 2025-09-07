Evil = Object:extend()

function Evil:new(x, y, width, height, speed, evils)
    self.x = x
    self.y = y
    self.width = width
    self.height = height
    self.speed = speed
    self.evils = evils
    self.hopes = hopes
end

function Evil:update(dt)
    self.x = self.x + self.speed * dt

    if self.x > love.graphics.getWidth() then
        table.remove(self.evils, 1)
    end

    for i, hope in ipairs(self.hopes) do
        if self.x < hope.x + hope.width and
           self.x + self.width > hope.x and
           self.y < hope.y + hope.height and
           self.y + self.height > hope.y then
            table.remove(self.hopes, i)
        end
    end

end

function Evil:draw()
    love.graphics.setColor(1, 0, 0)
    love.graphics.rectangle("fill", self.x, self.y, self.width, self.height)
    love.graphics.setColor(1, 1, 1)
end
