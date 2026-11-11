local Animation = require("classes.animation")

local Whip = {}
Whip.__index = Whip

function Whip:new(player)
    love.graphics.setDefaultFilter("nearest", "nearest")
    local whip = setmetatable({}, Whip)
    whip.player = player
    whip.image = love.graphics.newImage("assets/whip.png")
    return whip
end

function Whip:draw()
    local direction = self.player.direction
    local x = self.player.x + direction * 6
    local y = self.player.y
    love.graphics.draw(
        self.image,
        x,
        y,
        0,
        direction,
        1,
        0,
        self.image:getHeight() / 2
    )
end


return Whip