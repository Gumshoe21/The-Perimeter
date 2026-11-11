local anim8 = require("libraries.anim8")

Animation = {}
Animation.__index = Animation

function Animation:new(character)
    local animation = setmetatable({}, Animation)

    -- sharp pixels
    love.graphics.setDefaultFilter("nearest", "nearest")

    if character == "player" then
        animation.player = {}
        animation.player.image = love.graphics.newImage("assets/player.png")
        animation.player.grid = anim8.newGrid(
            16,
            16,
            animation.player.image:getWidth(),
            animation.player.image:getHeight()
        )
        animation.player.idle = anim8.newAnimation(
            animation.player.grid("1-1", 1),
            0.1
        )
        animation.player.run = anim8.newAnimation(
            animation.player.grid("1-3", 1),
            0.080
        )
        animation.player.jump = anim8.newAnimation(
            animation.player.grid("4-4", 1),
            0.1
        )
        animation.player.climbIdle = anim8.newAnimation(
        animation.player.grid("5-5", 1),
            0.1
        )
        animation.player.climb = anim8.newAnimation(
            animation.player.grid("5-6", 1),
            0.1
        )
        animation.player.current = animation.player.idle
    end

    if character == "lion" then
        animation.lion = {}
        animation.lion.image = love.graphics.newImage("assets/lion.png")
        animation.lion.grid = anim8.newGrid(
            32,
            16,
            animation.lion.image:getWidth(),
            animation.lion.image:getHeight()
        )
        animation.lion.idle = anim8.newAnimation(
            animation.lion.grid("1-8", 1),
            0.1
        )
        animation.lion.current = animation.lion.idle
    end

    return animation
end

function Animation:setState(anim, state)
    local nextAnimation = self[anim][state]

    if nextAnimation and self[anim].current ~= nextAnimation then
        self[anim].current = nextAnimation
        self[anim].current:gotoFrame(1)
    end
end

function Animation:update(anim, dt)
    self[anim].current:update(dt)
end

function Animation:draw(x, y, direction, anim)
    self[anim].current:draw(
        self[anim].image,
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