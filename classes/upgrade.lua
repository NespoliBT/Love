require "utilities/format"
Upgrade = Object:extend()

function Upgrade:new(x, y, description, cost, func, width, height)
    self.x = x
    self.y = y
    self.description = description
    self.startCost = cost
    self.cost = self.startCost
    self.func = func
    self.width = width
    self.height = height

    self.bought = 0
end

function Upgrade:update(points, dt)
    if(self.bought == 0) then
        return
    end

    self.func(points,self.bought, dt)
    self.cost = (self.startCost * self.bought)^1.5
end

function Upgrade:draw()
    love.graphics.setColor(0.2, 0.2, 0.2)
    love.graphics.rectangle("fill", self.x, self.y, self.width, self.height)
    love.graphics.setColor(1, 1, 1)
    love.graphics.rectangle("line", self.x, self.y, self.width, self.height)

    local text = Text(
        self.x + 10, self.y + 5,
        self.description .. "\nCost: " .. formatValue(math.floor(self.cost)) .. "\nOwned: " .. self.bought,
        small_font,
        nil,
        self.width
    )
    text:draw()

end
