require "data/fonts"
Text = Object:extend()

function Text:new(x, y, str, font, align, limit, color)
    self.x = x
    self.y = y
    self.str = str
    self.font = font or regular_font
    self.align = align
    self.color = color or {1, 1, 1}
    self.limit = limit or love.graphics.getWidth()

    self.text = love.graphics.newText(self.font, self.str)
    self.width = self.text:getWidth()
    self.height = self.text:getHeight()
    
    if (self.align) then
        self:applyAlignment()
    end
end

function Text:applyAlignment()
    if (self.align == "center") then
        self.x = self.x - (self.width / 2)
    elseif (self.align == "right") then
        self.x = self.x + (self.limit - self.width)
    elseif (self.align == "bottom") then
        self.y = love.graphics.getHeight() - self.height + self.y
    end
end

function Text:draw()
    love.graphics.setColor(self.color)
    love.graphics.draw(self.text, self.x, self.y)
    love.graphics.setColor(1, 1, 1)
end