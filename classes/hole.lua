Hole = Object:extend()

function Hole:new(x, y, width, height)
    self.x = x
    self.y = y
    self.width = width
    self.height = height
end

function Hole:update(points, hopes)
    for i, hope in ipairs(hopes) do
        if(hope.y > self.y + self.height + 10) then
            points.value = points.value + pointsPerClick
            table.remove(hopes, i)
        end
    end
end

function Hole:draw()
    love.graphics.setColor(0, 0, 0)
    love.graphics.rectangle("fill", self.x, self.y, self.width, self.height)
    love.graphics.setColor(1, 1, 1)
end
