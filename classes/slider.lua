Slider = {}

function Slider:load(origX, origY, sliderW, sliderH)
    self.origX = origX 
    self.origY = origY
    self.sliderW = sliderW
    self.sliderH = sliderH
    self.working = "line"
end

function Slider:update(dt)
    if self:mouseIsInBounds() then 
        self.working = "fill"
    else
        self.working = "line"
    end
end

function love.mousemoved()
end

function Slider:mouseIsInBounds()
    local mouseX, mouseY = love.mouse.getPosition()
    return (mouseX >= self.origX and
        mouseX <= self.sliderW) and 
        (mouseY >= self.origY and
        mouseY <= self.sliderH)
end

function Slider:draw()
    love.graphics.push()
    love.graphics.translate(self.origX, self.origY)
    love.graphics.setColor(0,1,0,0.8)
    love.graphics.rectangle(self.working, 0, 0, self.sliderW, self.sliderH)
    love.graphics.setColor(1,1,1)
    -- love.graphics.print(self.working)
    love.graphics.print(tostring(self:mouseIsInBounds()))
    love.graphics.pop()
end
