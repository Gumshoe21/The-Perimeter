local STI = require("sti")
require("classes/player")
require("classes/debug")
require("classes.animation")

function love.load()
	Map = STI("map/1.lua", {"box2d"})
	World = love.physics.newWorld(0,0)
	World:setCallbacks(beginContact, endContact)
	Map:box2d_init(World)
	Map.layers.solid.visible = false
	Map.layers.object_layer_ladders.visible = false
	Player:load()
    Debug:load()
end

function love.update(dt)
	World:update(dt)
	Player:update(dt)
    Debug:update()
end

function love.draw()
	Map:draw(0, 0, 4, 4)
	love.graphics.push()
	love.graphics.scale(4,4)

	Player:draw()

	love.graphics.pop()
    Debug:draw()
    if Player:isOnLadder(Map) then 
        love.graphics.print("true")
    else
        love.graphics.print("false")
    end
end

function love.keypressed(key)
	Player:jump(key)
end

function beginContact(a, b, collision)
	Player:beginContact(a, b, collision)
end

function endContact(a, b, collision)
	Player:endContact(a, b, collision)
end
