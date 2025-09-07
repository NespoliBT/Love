require "data/globals"
Hope = Object:extend()

function Hope:new(x, y)
    self.x = x
    self.y = y
    self.width = 14
    self.height = 14
end

function Hope:update(dt)
    self.y = self.y + (dt * 100)
end

function Hope:draw()
    local colorLevel = math.floor((pointsPerClick - 1) / 10)  % 5
    local r, g, b = 1, 1, 1
    
    if(colorLevel == 0) then
        r, g, b = 1, 1, 1
    elseif(colorLevel == 1) then
        r, g, b = 1, 0.2, 0.2
    elseif(colorLevel == 2) then
        r, g, b = 1, 0.5, 0.2
    elseif(colorLevel == 3) then
        r, g, b = 0.8, 1, 0.3
    elseif(colorLevel == 4) then
        r, g, b = 0.5, 1, 0.2
    end

    love.graphics.setColor(r, g, b)

    love.graphics.rectangle("fill", self.x, self.y, self.width, self.height)
    love.graphics.setColor(1, 1, 1)
end
