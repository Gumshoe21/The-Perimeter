require("classes/player")
require("classes/slider")

Debug = {
}

function Debug:load()
    -- menu
    self.menuX = 25
    self.menuY = 25
    self.lineGap = 25
    -- line gap
    self.posInitialLine = 25
    self.posPlayerX = self:getLineGap()
    self.posPlayerY = self:getLineGap()
    self.posPlayerXVel = self:getLineGap()
    self.posPlayerYVel = self:getLineGap()
    self.maxSpeed = self:getLineGap()
    self.posAcceleration = self:getLineGap()
    self.posFriction = self:getLineGap()
    self.posGravity = self:getLineGap()
    self.posJumpAmount = self:getLineGap()
    self.posGrounded = self:getLineGap()
    self.mx = self:getLineGap()
    self.my = self:getLineGap()
    -- fonts
    self.lineFont = love.graphics.newFont(18)

    self.sliders = {
        Slider:new(Player, "maxSpeed", 0, 300, 200, 300),
        Slider:new(Player, "gravity", 0, 3000, 200, 350),
        Slider:new(Player, "acceleration", 0, 5000, 200, 400)
    }
end

function Debug:update(dt)
    for _, slider in ipairs(self.sliders) do
        slider:update(dt)
    end
end

function Debug:draw()
    love.graphics.setFont(self.lineFont)

    self:menu()
    -- for _, slider in ipairs(self.sliders) do
    --     slider:draw()
    -- end
    self.sliders[1]:draw()
    self.sliders[2]:draw()
    self.sliders[3]:draw()

end

function Debug:print(text, dec, x, y)
    return love.graphics.print("" .. text .. ": " .. self:formatDecimalToString(dec) .. "", x, y)
end

-- returns string rep of decimal, rounded to tenths
function Debug:formatDecimalToString(dec)
    return string.format("%.2f", dec)
end

-- MENU

function Debug:menu()
    love.graphics.push()

    love.graphics.translate(self.menuX, self.menuY)
    love.graphics.setColor(0,0,0, 0.8)
    love.graphics.rectangle("fill", self.menuX, self.menuY, love.graphics.getWidth() / 2, love.graphics.getHeight() / 2)
    love.graphics.setColor(1,1,1)
    self:drawMenuItems()

    love.graphics.pop()
end

function Debug:getLineGap()
    local currentLineGap = self.lineGap
    self.lineGap = self.lineGap + 25 
    return currentLineGap
end

function Debug:drawMenuItems()
    self:print("Player X", Player.x, self.menuX, self.posInitialLine)
    self:print("Player Y", Player.y, self.menuX, self.posPlayerY)
    self:print("Player vx", Player.xVel, self.menuX, self.posPlayerXVel)
    self:print("Player vy", Player.yVel, self.menuX, self.posPlayerYVel)
    self:print("mx", love.mouse.getX(), self.menuX, self.mx)
    self:print("mx", love.mouse.getY(), self.menuY, self.my)
end