-- local STI = require("sti")
-- require("player")

-- function love.load()
-- 	Map = STI("map/1.lua", {"box2d"}) -- Load the our map file using the library STI
-- 	World = love.physics.newWorld(0,0) -- Creates the physics-world (Box2d)
-- 	Map:box2d_init(World) --STI loads our solid layer and creates it into the physics-world.
-- 	Map.layers.solid.visible = false -- Hides the solid layer from drawing.
-- 	-- background = love.graphics.newImage("assets/background.png") -- Load the background image
-- 	Player:load()
-- end

-- function love.update(dt)
-- 	World:update(dt) --Updates the physical world so that objects can move, otherwise everything will be frozen
-- 	Player:update(dt)
-- end

-- function love.draw()
-- 	-- love.graphics.draw(background) -- Draws the background image at 0,0 - drawn before the map so its drawn behind the map 
-- 	Map:draw(0, 0, 4, 4) -- Draws the Map at 0,0 with a scale of 200%
-- 	love.graphics.push() -- "Saves" the current state
-- 	love.graphics.scale(4,4) --Scales everything to 200%, since the scaling we did earlier for the Map only applies to the map. this applies scaling to everything
-- 		--Anything drawn here will have 200% scale
-- 	Player:draw() -- important to have this after the scale function and before the pop
-- 	love.graphics.pop() -- Returns to the saved state, everything is back to 100% scale
-- end



local STI = require("sti")
require("classes/player")
require("classes/debug")
require("classes/animation")

function love.load()
	Map = STI("map/1.lua", {"box2d"})
	World = love.physics.newWorld(0,0)
	World:setCallbacks(beginContact, endContact)
	Map:box2d_init(World)
	Map.layers.solid.visible = false
	Player:load()
    Debug:load()
    Animation:load()
end

function love.update(dt)
	World:update(dt)
	Player:update(dt)
    Animation:update(dt)
    Debug:update()
end

function love.draw()
	Map:draw(0, 0, 4, 4)
	love.graphics.push()
	love.graphics.scale(4,4)

	Player:draw()

	love.graphics.pop()
    Debug:draw()
    Animation:draw()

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
