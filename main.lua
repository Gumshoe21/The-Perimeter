
local STI = require("sti")
require("classes/player")
require("classes/debug")
require("classes.animation")

local Lion = require("classes.lion")

local lions = {}

local SCALE = 4
local camX, camY = 0, 0

function love.load()
    love.graphics.setDefaultFilter("nearest", "nearest")

    Map = STI("map/1.lua", {"box2d"})

    World = love.physics.newWorld(0, 0)
    World:setCallbacks(beginContact, endContact)

    Map:box2d_init(World)

    Map.layers.solid.visible = false
    -- Map.layers.object_layer_ladders.visible = false

    Player:load(Map)
    Debug:load()

    -- Lions
    -- table.insert(lions, Lion:new(100, 100))
    -- table.insert(lions, Lion:new(200, 100))
    -- table.insert(lions, Lion:new(300, 100))
end

function love.update(dt)
    World:update(dt)
    Player:update(dt)
    Debug:update()

    for _, lion in ipairs(lions) do
        lion:update(dt)
    end

    -- Visible area in world coordinates
    local viewW = love.graphics.getWidth() / SCALE
    local viewH = love.graphics.getHeight() / SCALE

    -- Map dimensions
    local mapW = Map.width * Map.tilewidth
    local mapH = Map.height * Map.tileheight

    -- Center camera on player
    local targetX = Player.x - viewW / 2
    local targetY = Player.y - viewH / 2

    -- Clamp camera to map boundaries
    camX = math.max(
        0,
        math.min(targetX, math.max(0, mapW - viewW))
    )

    camY = math.max(
        0,
        math.min(targetY, math.max(0, mapH - viewH))
    )
end

function love.draw()
    -- Round camera position for pixel-perfect rendering
    local drawCamX = math.floor(camX + 0.5)
    local drawCamY = math.floor(camY + 0.5)

    love.graphics.setColor(1, 1, 1, 1)

    -- Draw STI map with camera offset and 4x scaling
    Map:draw(-drawCamX, -drawCamY, SCALE, SCALE)

    -- Apply matching transformation to player and lions
    love.graphics.push("all")

    love.graphics.scale(SCALE, SCALE)
    love.graphics.translate(-drawCamX, -drawCamY)

    Player:draw()

    for _, lion in ipairs(lions) do
        lion:draw()
    end

    love.graphics.pop()

    -- Draw debug interface without camera transformation
    love.graphics.setColor(1, 1, 1, 1)
    Debug:draw()
end

function love.keypressed(key)
    Player:jump(key)
    Player:handleInitialClimb(key)
    Player:handleInitialDescent(key)

    if key == "j" then
        Player.whip:attack()
    end
end

function beginContact(a, b, collision)
    Player:beginContact(a, b, collision)
end

function endContact(a, b, collision)
    Player:endContact(a, b, collision)
end
