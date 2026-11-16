
local Animation = require("classes.animation")
local Whip = require("classes.whip")
Player = {}

function Player:load(map)
    -- map
    self.map = assert(map, "Player:load() requires a valid STI map")

    self.whip =  Whip:new(self)
    -- fundamental attrs.
    self.x = 0
    self.y = 0
    self.width = 16
    self.height = 16

    -- gravity vals.
    self.xVel = 0
    self.yVel = 0
    self.maxSpeed = 50
    self.acceleration = 4000
    self.friction = 3500
    self.gravity = 1500
    self.jumpAmount = -200

    -- player states
    self.grounded = false
    self.climbing = false
    self.climbSpeed = 50
    self.activeLadder = nil
    self.currentGroundCollision = nil

    -- physics
    self.physics = {}
    
    -- dynamic bodies collide with everything
    self.physics.body = love.physics.newBody(
        World, self.x, self.y, "dynamic"
    )

    -- prevents body from rotating
    self.physics.body:setFixedRotation(true)

    -- shape to attach to fixture
    -- origin is CENTER
    self.physics.shape = love.physics.newRectangleShape(
        self.width, self.height
    )

    -- fixtures attach shapes to bodies
    self.physics.fixture = love.physics.newFixture(
        self.physics.body, self.physics.shape
    )
    -- determines how shapes react when they "slide" along other shapes. 
    -- low friction = slippery 
    -- high friction = rough 
    self.physics.fixture:setFriction(0)

    -- direction for animation, 1 = right, -1 = left
    self.direction = 1
    self.animation = Animation:new("player")
end

function Player:update(dt)
    -- read current box2D pos. and assign to our own class vars
    self.x, self.y = self.physics.body:getPosition()

    -- climbing
    if self.climbing then
        self:handleMovementClimbing(dt)
    -- not climbing
    else
        self:move(dt)
        self:applyGravity(dt)

        -- speed + direction
        self.physics.body:setLinearVelocity(
            self.xVel, self.yVel
        )
    end

    self:updateAnimation()
    self.animation:update("player", dt)
    -- self.whip:update(dt)
end

-- GRAVITY

function Player:applyGravity(dt)
    -- if in the air
    if not self.grounded and not self.climbing then
        self.yVel = self.yVel + self.gravity * dt
    end
end

-- LADDER COLLISION

function Player:collidingWithLadder()
    return self:getClimbableLadder() ~= nil
end

function Player:aboveLadder()
    return self:getDescendableLadder() ~= nil
end

function Player:getDescendableLadder()
    if not self.map then
        return nil
    end

    local layer = self.map.layers["object_layer_ladders"]

    if not layer then
        return nil
    end

    local px = self.x - self.width / 2
    local py = self.y - self.height / 2
    local pw = self.width
    local ph = self.height

    -- the max allowed distance in px between player's feet and top of ladder
    local tolerance = 8

    for _, ladder in ipairs(layer.objects) do
        -- check hor. overlap only, no vert.
        local horizontalOverlap =
            px < ladder.x + ladder.width / 2
            and px + pw / 2 > ladder.x

        local playerBottom = py + ph

        -- playerBottom = 100
        -- ladder.y = 104
        -- abs(100 - 104) = 4 and is <= tolerance (8)
        local nearLadderTop =
            math.abs(playerBottom - ladder.y) <= tolerance

        if horizontalOverlap and nearLadderTop then
            return ladder
        end
    end

    return nil
end

function Player:getClimbableLadder()
    if not self.map then
        return nil
    end

    local layer = self.map.layers["object_layer_ladders"]

    if not layer then
        return nil
    end

    local px = self.x - self.width / 2
    local py = self.y - self.height / 2
    local pw = self.width
    local ph = self.height

    -- AABB collision detection
    for _, ladder in ipairs(layer.objects) do
        if px < ladder.x + (ladder.width / 2)
        and px + (pw / 2) > ladder.x
        and py < ladder.y + ladder.height
        and py + ph > ladder.y then
            return ladder
        end
    end

    return nil
end

-- CLIMBING

function Player:handleInitialClimb(key)
    if self.climbing then
        return
    end

    if key ~= "w" and key ~= "up" then
        return
    end

    local ladder = self:getClimbableLadder()

    if ladder then
        self:setInitialClimbingVals(ladder)
    end
end

function Player:handleInitialDescent(key)
    if self.climbing then
        return
    end

    if key ~= "s" and key ~= "down" then
        return
    end

    local ladder = self:getDescendableLadder()

    if ladder then
        self:setInitialDescendingVals(ladder)
    end
end

function Player:setInitialDescendingVals(ladder)
    self.activeLadder = ladder
    self.climbing = true
    self.grounded = false
    self.currentGroundCollision = nil

    self.xVel = 0
    self.yVel = 0

    -- center player at ladder hor. center
    self.x = ladder.x + ladder.width / 2
    self.y = ladder.y - ladder.width / 2

    -- Preserve current vertical position
    self.physics.body:setPosition(self.x, self.y)

    -- Stop existing physics movement
    self.physics.body:setLinearVelocity(0, 0)

    -- Disable physical response while climbing
    self.physics.body:setActive(false)
end

function Player:setInitialClimbingVals(ladder)
    self.activeLadder = ladder
    self.climbing = true
    self.grounded = false
    self.currentGroundCollision = nil

    self.xVel = 0
    self.yVel = 0

    -- Center player horizontally on ladder
    self.x = ladder.x + ladder.width / 2

    -- Preserve current vertical position
    self.physics.body:setPosition(self.x, self.y)

    -- Stop existing physics movement
    self.physics.body:setLinearVelocity(0, 0)

    -- Disable physical response while climbing
    self.physics.body:setActive(false)
end

function Player:handleMovementClimbing(dt)
    local ladder = self.activeLadder

    if not ladder then
        self:stopClimbing()
        return
    end

    local movement = 0

    if love.keyboard.isDown("w", "up") then
        movement = -self.climbSpeed * dt

    elseif love.keyboard.isDown("s", "down") then
        movement = self.climbSpeed * dt
    end

    self.y = self.y + movement

    -- Keep player horizontally aligned to ladder
    self.x = ladder.x + ladder.width / 2

    self.physics.body:setPosition(self.x, self.y)

    -- Stop climbing if player moves beyond ladder's ends
    local playerBottom = self.y + self.height / 2
    local playerTop = self.y - self.height / 2

    if (playerBottom < ladder.y
    or playerTop > ladder.y + ladder.height)
    or playerBottom > ladder.y + ladder.height then
        self:stopClimbing()
    end
end

function Player:stopClimbing()
    if not self.climbing then
        return
    end

    self.climbing = false
    self.activeLadder = nil

    self.xVel = 0
    self.yVel = 0
    self.grounded = true
    self.currentGroundCollision = nil

    self.physics.body:setPosition(self.x, self.y)
    self.physics.body:setActive(true)
    self.physics.body:setLinearVelocity(0, 0)
end

function Player:setGroundedVals()
    self.yVel = 0
    self.grounded = true
end

-- HORIZONTAL MOVEMENT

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
    if self.climbing then
        return
    end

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

-- FRICTION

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

-- PHYSICS

function Player:syncPhysics()
    self.x, self.y = self.physics.body:getPosition()

    if not self.climbing then
        self.physics.body:setLinearVelocity(
            self.xVel, self.yVel
        )
    end
end

function Player:beginContact(a, b, collision)
    if self.climbing or self.grounded then
        return
    end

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

function Player:endContact(a, b, collision)
    if self.climbing then
        return
    end

    if a == self.physics.fixture
    or b == self.physics.fixture then

        if self.currentGroundCollision == collision then
            self.grounded = false
            self.currentGroundCollision = nil
        end
    end
end

-- JUMPING

function Player:jump(key)
    if self.climbing then
        return
    end

    -- W/up starts climbing when touching a ladder
    if (key == "w" or key == "up")
    and self:collidingWithLadder() then
        return
    end

    if (key == "w" or key == "up")
    and self.grounded then
        self.yVel = self.jumpAmount
        self.grounded = false
        self.currentGroundCollision = nil
    end
end

-- ANIMATION

function Player:updateAnimation(dt)
    if self.climbing
    and love.keyboard.isDown("w", "up", "s", "down") then
        self.animation:setState("player", "climb")

    elseif self.climbing then
        self.animation:setState("player", "climbIdle")

    elseif not self.grounded then
        self.animation:setState("player", "jump")

    elseif self.xVel ~= 0 then
        self.animation:setState("player", "run")

    else
        self.animation:setState("player", "idle")
    end
end

function Player:draw()
    self.animation:draw(
        math.floor(self.x + 0.5),
        math.floor(self.y + 0.5),
        self.direction,
        "player"
    )
end
-- function Player:attack()
--     self.whip:attack()
-- end
