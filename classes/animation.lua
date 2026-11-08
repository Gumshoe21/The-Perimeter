local anim8 = require("libraries.anim8")

Animation = {}
Animation.__index = Animation

function Animation:new()
    local animation = setmetatable({}, Animation)

    -- Sharp pixels
    love.graphics.setDefaultFilter("nearest", "nearest")

    -- Load spritesheet
    animation.image = love.graphics.newImage("assets/player.png")

    -- Create sprite grid
    animation.grid = anim8.newGrid(
        16,
        16,
        animation.image:getWidth(),
        animation.image:getHeight()
    )

    animation.idle = anim8.newAnimation(
        animation.grid("1-1", 1),
        0.1
    )

    animation.run = anim8.newAnimation(
        animation.grid("1-3", 1),
        0.080
    )

    animation.jump = anim8.newAnimation(
        animation.grid("4-4", 1),
        0.1
    )

    animation.climbIdle = anim8.newAnimation(
    animation.grid("5-5", 1),
        0.1
    )

    animation.climb = anim8.newAnimation(
        animation.grid("5-6", 1),
        0.1
    )

    animation.current = animation.idle

    return animation
end

function Animation:setState(state)
    local nextAnimation = self[state]

    if nextAnimation and self.current ~= nextAnimation then
        self.current = nextAnimation
        self.current:gotoFrame(1)
    end
end

function Animation:update(dt)
    self.current:update(dt)
end

function Animation:draw(x, y, direction)
    self.current:draw(
        self.image,
        x,
        y,
        0,
        direction,
        1,
        8,
        8
    )
end

return Animation