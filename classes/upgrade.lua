require "utilities"
Upgrade = Object:extend()

function Upgrade:new(x, y, description, cost, func)
    self.x = x
    self.y = y
    self.description = description
    self.startCost = cost
    self.cost = self.startCost
    self.func = func
    self.width = 100
    self.height = 60

    self.bought = 0
end

function Upgrade:update(points, dt)
    if(self.bought == 0) then
        return
    end
    self.func(points,self.bought, dt)

    self.cost = self.startCost * self.bought * 1.3
end

function Upgrade:draw()
    love.graphics.rectangle("fill", self.x, self.y, self.width, self.height)
    love.graphics.setColor(0, 0, 0)
    love.graphics.print(self.description, self.x + 5, self.y + 5)
    love.graphics.print("Cost: " .. formatValue(self.cost), self.x + 5, self.y + 20)
    love.graphics.print("Owned: " .. self.bought, self.x + 5, self.y + 35)
    love.graphics.setColor(1, 1, 1)
end
