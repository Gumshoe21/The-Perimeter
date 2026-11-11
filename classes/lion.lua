
local Animation = require("classes.animation")

local Lion = {}
Lion.__index = Lion

function Lion:new(x, y)
    local lion = setmetatable({}, Lion)

    -- Position
    lion.x = x
    lion.y = y

    -- Dimensions
    lion.width = 32
    lion.height = 16
-- gravity vals.
    self.xVel = 0
    self.yVel = 0
    self.maxSpeed = 50
    self.acceleration = 4000
    self.friction = 3500
    self.gravity = 1500
    self.jumpAmount = -200
    -- Movement
    lion.speed = 0
    lion.direction = -1

    -- Physics
    lion.physics = {}

    lion.physics.body = love.physics.newBody(
        World,
        lion.x,
        lion.y,
        "dynamic"
    )

    lion.physics.body:setFixedRotation(true)

    lion.physics.shape = love.physics.newRectangleShape(
        lion.width,
        lion.height
    )

    lion.physics.fixture = love.physics.newFixture(
        lion.physics.body,
        lion.physics.shape
    )

    -- Each lion gets its own animation instance
    lion.animation = Animation:new("lion")

    return lion
end

function Lion:update(dt)
    -- Move horizontally
    local vx = self.direction * self.speed
    local _, vy = self.physics.body:getLinearVelocity()

    self.physics.body:setLinearVelocity(vx, vy)

    -- Synchronize position
    self.x, self.y = self.physics.body:getPosition()

    -- Update animation
    self.animation:setState("lion", "idle")
    self.animation:update("lion", dt)
    self:applyGravity(dt)
    self:syncPhysics()
end

function Lion:applyGravity(dt)
    -- if in the air
        self.yVel = self.yVel + self.gravity * dt
end

function Lion:syncPhysics()
    self.x, self.y = self.physics.body:getPosition()

    if not self.climbing then
        self.physics.body:setLinearVelocity(
            self.xVel, self.yVel
        )
    end
end

function Lion:draw()
    self.animation:draw(
        self.x,
        self.y,
        self.direction,
        "lion"
    )
end

return Lion
