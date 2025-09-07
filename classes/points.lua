require "utilities/format"
require "utilities/text"
require "data/fonts"

Point = Object:extend()

function Point:new(x, y, maxWidth)
    self.x = x
    self.y = y
    self.maxWidth = maxWidth or love.graphics.getWidth()

    self.value = 0
end

function Point:update(dt)
    
end

function Point:draw()
    local text = Text(
        self.x, self.y,
        "Points: " .. formatValue(self.value),
        big_font,
        "bottom",
        self.maxWidth,
        {0, 0, 0}
    )
    print(text.y, love.graphics.getHeight())
    text:draw()
end

