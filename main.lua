local STI = require("sti")
require("classes/player")
require("classes/debug")
require("classes.animation")

local Lion = require("classes.lion")

local lions = {}
function love.load()
	Map = STI("map/1.lua", {"box2d"})
	World = love.physics.newWorld(0,0)
	World:setCallbacks(beginContact, endContact)
	Map:box2d_init(World)
	Map.layers.solid.visible = false
	Map.layers.object_layer_ladders.visible = false
	Map.layers.posts.visible = false
	Player:load(Map)
    Debug:load()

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
end

function love.draw()
    local SCALE = 4

    -- Scale the Tiled map directly
    Map:draw(0, 0, SCALE, SCALE)

    -- Scale player and lions
    love.graphics.push()
    love.graphics.scale(SCALE, SCALE)

    Player:draw()

    for _, lion in ipairs(lions) do
        lion:draw()
    end

    love.graphics.pop()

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
