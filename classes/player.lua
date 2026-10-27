-- Player = {}

-- function Player:load()
-- 	-- player position
-- 	self.x = 100
-- 	self.y = 0
-- 	-- player dimensions
-- 	self.width = 16
-- 	self.height = 16
-- 	-- used to move player, 0 by default
-- 	self.xVel = 0
--     self.yVel = 100
-- 	-- determines pixel per sec player can move
-- 	-- maxSpeed (200) / acceleration (4000) = 0.05 seconds for player to reach maxSpeed
-- 	-- maxSpeed (200) / friction (3500) / = 0.0571 sec to stop
-- 	self.maxSpeed = 200
-- 	self.acceleration = 4000
-- 	self.friction = 3500

-- 	-- stores all the player's physical collision info
-- 	self.physics = {}
-- 	-- body keeps track of position, velocity, rotation, and more (where it is and where it's going')
-- 	self.physics.body = love.physics.newBody(World, self.x, self.y, "dynamic")
-- 	-- by default bodies rotate, so we turn this off
-- 	self.physics.body:setFixedRotation(true)
-- 	-- giving player a shape
-- 	self.physics.shape = love.physics.newRectangleShape(self.width, self.height)
-- 	-- connecting shape and body
-- 	self.physics.fixture = love.physics.newFixture(self.physics.body, self.physics.shape)
-- end

-- function Player:update(dt)
-- 	self:syncPhysics()
-- 	self:move(dt)
-- end

-- function Player:move(dt)
--     -- Check whether the D key OR right arrow key is held down.
--     -- isDown() returns true if at least one specified key is pressed.
--     if love.keyboard.isDown("d", "right") then

--         -- Only accelerate right if our current horizontal
--         -- velocity is less than the maximum allowed speed.
--         -- if 0 < 200
--         if self.xVel < self.maxSpeed then

--             -- Calculate what our velocity WOULD be if we
--             -- accelerated for the duration of this frame.
--             --
--             -- If that new velocity would still be below
--             -- maxSpeed, we can apply the acceleration normally.
--             -- if 0 + 4000 * (1/60 (0.0166666666666667)) = 66.66668 < 200
--             -- frame 1: 66.6668 
--             -- frame 2: 133.33336
--             if self.xVel + self.acceleration * dt < self.maxSpeed then

--                 -- Increase our horizontal velocity.
--                 -- Positive velocity means movement to the right.
--                 -- 0 = 0 + 66.66668
--                 self.xVel = self.xVel + self.acceleration * dt

--             else
--                 -- The calculated velocity would reach or exceed
--                 -- the maximum, so cap it at maxSpeed.
--                 -- This prevents the player from moving too fast.
--                 -- 0 = 200
--                 self.xVel = self.maxSpeed
--             end
--         end

--     -- If right is not pressed, check whether A or left is pressed.
--     elseif love.keyboard.isDown("a", "left") then

--         -- Only accelerate left if horizontal velocity
--         -- is greater than the negative maximum speed.
--         if self.xVel > -self.maxSpeed then

--             -- Calculate the velocity after subtracting
--             -- acceleration for this frame.
--             --
--             -- Check whether the result is still greater
--             -- than the negative maximum speed.
--             if self.xVel - self.acceleration * dt > -self.maxSpeed then

--                 -- Decrease horizontal velocity.
--                 -- Negative velocity means movement to the left.
--                 self.xVel = self.xVel - self.acceleration * dt

--             else
--                 -- We've reached or would exceed the maximum
--                 -- speed to the left, so cap velocity at -maxSpeed.
--                 self.xVel = -self.maxSpeed
--             end
--         end
--     end

-- end
-- function Player:move(dt)
--    if love.keyboard.isDown("d", "right") then
--       if self.xVel < self.maxSpeed then
--          if self.xVel + self.acceleration * dt < self.maxSpeed then
--             self.xVel = self.xVel + self.acceleration * dt
--          else
--             self.xVel = self.maxSpeed
--          end
--       end
--    elseif love.keyboard.isDown("a", "left") then
--       if self.xVel > -self.maxSpeed then
--          if self.xVel - self.acceleration * dt > -self.maxSpeed then
--             self.xVel = self.xVel - self.acceleration * dt
--          else
--             self.xVel = -self.maxSpeed
--          end
--       end
--    else
--       self:applyFriction(dt)
--    end
-- end

-- function Player:applyFriction(dt)
--    if self.xVel > 0 then
--       if self.xVel - self.friction * dt > 0 then
--          self.xVel = self.xVel - self.friction * dt
--       else
--          self.xVel = 0
--       end
--    elseif self.xVel < 0 then
--       if self.xVel + self.friction * dt < 0 then
--          self.xVel = self.xVel + self.friction * dt
--       else
--          self.xVel = 0
--       end
--    end
-- end

-- function Player:syncPhysics()
-- 	self.x = self.physics.body:getX()
-- 	self.y = self.physics.body:getY()
-- 	-- make body use our velocity values
-- 	self.physics.body:setLinearVelocity(self.xVel, self.yVel)
-- end

-- function Player:draw()
-- 	love.graphics.rectangle("fill", self.x - self.width / 2, self.y - self.height / 2, self.width, self.height)
-- end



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

   self.physics = {}
   self.physics.body = love.physics.newBody(World, self.x, self.y, "dynamic")
   self.physics.body:setFixedRotation(true)
   self.physics.shape = love.physics.newRectangleShape(self.width, self.height)
   self.physics.fixture = love.physics.newFixture(self.physics.body, self.physics.shape)
   self.physics.fixture:setFriction(0)
end

function Player:getXVel()
    return self.xVel
end

function Player:update(dt)
   self:syncPhysics()
   self:move(dt)
   self:applyGravity(dt)
end

-- GRAVITY

function Player:applyGravity(dt)
   if not self.grounded then
      self.yVel = self.yVel + self.gravity * dt
   end
end

-- MOVEMENT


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
        self:handleMovementRight(dt)
    elseif love.keyboard.isDown("a", "left") then
        self:handleMovementLeft(dt)
    else
      self:applyFriction(dt)
   end
end
-- FRICTION


function Player:handleFrictionLeft(dt)
    if self.xVel - self.friction * dt > 0 then
        self.xVel = self.xVel - self.friction * dt
    else
        self.xVel = 0
    end
end

function Player:handleFrictionRight(dt)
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
   love.graphics.rectangle("fill", self.x - self.width / 2, self.y - self.height / 2, self.width, self.height)
end
