Slider = {}

function Slider:load(controlledVal, min, max)
    self.knobW = 20
    self.knobH = 20
    self.sliderX = 200
    self.sliderY = 300
    self.sliderW = 300
    self.sliderH = 10
    self.sliderValue = 0.5
    self.min = min
    self.max = max
    self.working = "line" -- TODO
    self.controlledVal = controlledVal
    self.isDragging = false
end

function Slider:update(dt)
    self.working = Slider:mouseIsInBounds() and "fill" or "line"

    self:test()
    

end

function Slider:clicked()
    if self:mouseIsInBounds() then 
        return love.mouse.isDown(1)
    end
end


function Slider:mouseIsInBounds()
    local knobX = self.sliderX + (self.sliderValue * self.sliderW)
    local knobY = self.sliderY

    local mx, my = love.mouse.getPosition()

    return (
        mx >= knobX - self.knobW / 2
        and
        mx <= knobX + self.knobW / 2
        and
        my >= knobY - self.knobH / 2
        and
        my <= knobY + self.knobH / 2
    )
end

function Slider:draw()
    -- 1. Draw Slider Track
    love.graphics.setColor(
        0.3,
        0.3,
        0.3
    )
    love.graphics.rectangle(
        "fill", 
        self.sliderX, 
        self.sliderY - self.sliderH / 2, 
        self.sliderW, self.sliderH, 4
    )

    -- 2. Draw Filled Progress Area
    love.graphics.setColor(
        0.2,
        0.6, 
        1.0
    ) -- Vibrant blue
    love.graphics.rectangle(
        self.working, 
        self.sliderX, 
        self.sliderY - self.sliderH / 2, 
        self.sliderValue * self.sliderW, 
        self.sliderH, 
        4
    )


    -- 3. Draw Handle / Knob
    local knobX = self.sliderX + (self.sliderValue * self.sliderW)

    if self:clicked() then
        love.graphics.setColor(0.8, 0.9, 1.0) -- Highlight when dragged
    else
        love.graphics.setColor(1, 1, 1) -- White default
    end

    love.graphics.rectangle("fill", knobX - self.knobW / 2, self.sliderY - self.knobH / 2, self.knobW,self.knobH)

        -- 4. Print Current Value
    love.graphics.setColor(1, 1, 1)
    love.graphics.print(string.format("Value: %.2f", self.sliderValue), self.sliderX, self.sliderY - 40)
end


function Slider:test()
    local mx, my = love.mouse.getPosition()

    if love.mouse.isDown(1) then
        -- Start dragging if the mouse is inside the knob
        if self:mouseIsInBounds() then
            self.isDragging = true
        end
        -- Continue dragging even if the mouse leaves the knob
        if self.isDragging then
            local relativeX = math.max(0, math.min(mx - self.sliderX, self.sliderW))
            self.sliderValue = relativeX / self.sliderW 
        end

    else
        -- Stop dragging when the mouse button is released
        self.isDragging = false
    end
end
    -- love.graphics.setColor(0,1,0,0.8)

    -- love.graphics.rectangle(self.working, self.origX, self.origY, self.knobW, self.knobH)

    -- love.graphics.setColor(1,1,1)

    -- love.graphics.print(self.working)
    -- love.graphics.print(tostring(self:mouseIsInBounds()))
    -- love.graphics.print("mx: " .. tostring(love.mouse.getPosition(mouseX)))
    -- love.graphics.print("mx: " .. tostring(love.mouse.getPosition(mouseY)))
