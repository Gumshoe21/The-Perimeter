Slider = {}

function Slider:load(origX, origY, sliderW, sliderH, containerX, containerY)
    self.origX = origX 
    self.origY = origY
    self.containerX = containerX
    self.containerY = containerY
    self.sliderW = sliderW
    self.sliderH = sliderH
    self.working = "line"
end

function Slider:update(dt)

end

function Slider:clicked()
    local mouseX, mouseY = love.mouse.getPosition()
    if self:mouseIsInBounds() then 
        if love.mouse.isDown(1) then
            self.origX = mouseX - self.containerX - self.sliderW / 2
        end
    end
end


function Slider:mouseIsInBounds()
    local mouseX, mouseY = love.mouse.getPosition()
    return (mouseX + self.containerX >= self.origX and
        mouseX <= self.sliderW + self.origX + self.containerX) and
        (mouseY - self.containerY >= self.origY and
        mouseY <= self.sliderH + self.origY + self.containerY)
end


function Slider:draw()

    love.graphics.setColor(0,1,0,0.8)

    love.graphics.rectangle(self.working, self.origX, self.origY, self.sliderW, self.sliderH)

    love.graphics.setColor(1,1,1)

    -- love.graphics.print(self.working)
    -- love.graphics.print(tostring(self:mouseIsInBounds()))
    -- love.graphics.print("mx: " .. tostring(love.mouse.getPosition(mouseX)))
    -- love.graphics.print("mx: " .. tostring(love.mouse.getPosition(mouseY)))
end
