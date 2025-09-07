Pong = Object:extend()

function Pong:new(x, y, width, height)
    self.x = x
    self.y = y
    self.width = width
    self.height = height

    self.speed = 200
    self.direction = 0
    self.evils = evils
end

function Pong:update(dt)
    self.y = self.y + self.direction * self.speed * dt

    for i, evil in ipairs(self.evils) do
        if self.x < evil.x + evil.width and
           self.x + self.width > evil.x and
           self.y < evil.y + evil.height and
           self.y + self.height > evil.y then
            table.remove(self.evils, i)
        end
    end
end

function Pong:draw()
    love.graphics.setColor(1, 1, 1)
    love.graphics.rectangle("fill", self.x, self.y, self.width, self.height)
end
