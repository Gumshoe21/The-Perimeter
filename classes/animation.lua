local anim8 = require("libraries.anim8")

Animation = {}

function Animation:load()
    -- sharp pixels
    love.graphics.setDefaultFilter("nearest", "nearest")

    -- player and grid
    self.player = love.graphics.newImage('assets/player.png')
    self.grid = anim8.newGrid(16, 16, self.player:getWidth(), self.player:getHeight())

    -- animations

    -- idle
    self.idle = anim8.newAnimation(self.grid('1-1', 1), 0.1) 
    -- run
    self.run = anim8.newAnimation(self.grid('1-3', 1), 0.1)
    -- jump
    self.run = anim8.newAnimation(self.grid('4-4', 1), 0.1)
end


function Animation:update(dt)
    self.idle:update(dt)
end

function Animation:draw()
    self.idle:draw(self.player, 100, 200, 0, 8)
end