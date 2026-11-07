local Animation = require("classes.animation")

Player = {}

function Player:load()
    -- initialization
   self.x = 100
   self.y = 200
   self.width = 16
   self.height = 16 
   self.xVel = 0
   self.yVel = 0
   self.maxSpeed = 50 
   self.acceleration = 4000
   self.friction = 3500 
   self.gravity = 1500
   self.jumpAmount = -200
   self.grounded = false
   self.climbing = false

   self.physics = {}
   self.physics.body = love.physics.newBody(World, self.x, self.y, "dynamic")
   self.physics.body:setFixedRotation(true)
   self.physics.shape = love.physics.newRectangleShape(self.width, self.height)
   self.physics.fixture = love.physics.newFixture(self.physics.body, self.physics.shape)
   self.physics.fixture:setFriction(0)
   self.direction = 1
   self.animation = Animation:new()
end

function Player:update(dt)
   self:syncPhysics()
   self:move(dt)
   self:applyGravity(dt)
   self:updateAnimation()
   self.animation:update(dt)
end

-- GRAVITY

function Player:applyGravity(dt)
   if not self.grounded then
      self.yVel = self.yVel + self.gravity * dt
   end
end

-- MOVEMENT

function Player:isOnLadder(map)
    local layer = map.layers["object_layer_ladders"]

    if not layer then
        return false
    end

    local px = self.x - self.width / 2
    local py = self.y - self.height / 2
    local pw = self.width
    local ph = self.height
    -- AABB collision
    for _, ladder in ipairs(layer.objects) do
        if px < ladder.x + (ladder.width / 2)
        and px + (pw / 2) > ladder.x 
        and py < ladder.y + ladder.height
        and py + ph > ladder.y then
            return true
        end
    end

    return false
end

function Player:handleClimbing(map)
    if self:isOnLadder(map) then
        if love.keyboard.isDown("w", "up") then
            self.climbing = true
        end
    end
end


function Player:handleMovementRight(dt)
    if self.xVel < self.maxSpeed then
        if self.xVel + self.acceleration * dt < self.maxSpeed then
            self.xVel = self.xVel + self.acceleration * dt
        else
            self.xVel = self.maxSpeed
        end
    end
end

function Player:handleMovementLeft(dt)
    if self.xVel > -self.maxSpeed then
        if self.xVel - self.acceleration * dt > -self.maxSpeed then
            self.xVel = self.xVel - self.acceleration * dt
        else
            self.xVel = -self.maxSpeed
        end
    end
end

function Player:move(dt)
    if love.keyboard.isDown("d", "right") then
        self.direction = 1
        self:handleMovementRight(dt)

    elseif love.keyboard.isDown("a", "left") then
        self.direction = -1
        self:handleMovementLeft(dt)

    else
        self:applyFriction(dt)
    end
end


function Player:handleFrictionRight(dt)
    if self.xVel - self.friction * dt > 0 then
        self.xVel = self.xVel - self.friction * dt
    else
        self.xVel = 0
    end
end

function Player:handleFrictionLeft(dt)
    if self.xVel + self.friction * dt < 0 then
        self.xVel = self.xVel + self.friction * dt
    else
        self.xVel = 0
    end
end

function Player:applyFriction(dt)
    if self.xVel > 0 then
        self:handleFrictionRight(dt)
    elseif self.xVel < 0 then
        self:handleFrictionLeft(dt)
    end
end

function Player:syncPhysics()
   self.x, self.y = self.physics.body:getPosition()
   self.physics.body:setLinearVelocity(self.xVel, self.yVel)
end

function Player:beginContact(a, b, collision)
   if self.grounded == true then return end
   local nx, ny = collision:getNormal()
   if a == self.physics.fixture then
      if ny > 0 then
         self:land(collision)
      end
   elseif b == self.physics.fixture then
      if ny < 0 then
         self:land(collision)
      end
   end
end

function Player:land(collision)
   self.currentGroundCollision = collision
   self.yVel = 0
   self.grounded = true
end

function Player:jump(key)
   if (key == "w" or key == "up") and self.grounded then
      self.yVel = self.jumpAmount
      self.grounded = false
   end
end

function Player:endContact(a, b, collision)
   if a == self.physics.fixture or b == self.physics.fixture then
      if self.currentGroundCollision == collision then
         self.grounded = false
      end
   end
end

function Player:draw()
    self.animation:draw(
        self.x,
        self.y,
        self.direction
    )
end

function Player:updateAnimation()
    if not self.grounded then
        if self.yVel < 0 then
            self.animation:setState("jump")
        else
            self.animation:setState("jump")
        end

    elseif self.xVel ~= 0 then
        self.animation:setState("run")

    else
        self.animation:setState("idle")
    end
end