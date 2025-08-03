-- Creating a GUI
local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local TextBox = Instance.new("TextBox")
local ExecuteButton = Instance.new("TextButton")
local ClearButton = Instance.new("TextButton")

ScreenGui.Name = "SwelHub v3 EX"
 ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false

Frame.Name = "MainFrame"
Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Frame.BorderSizePixel = 2
Frame.Position = UDim2.new(0.25, 0, 0.2, 0)
Frame.Dimension = UDim2.new(0, 400, 0, 250)
Frame.Enabled = true
Frame.Draggable = true

Title.Name = "Title"
Title.Parent = Frame
Title.Background Opacity = 1.000
Title.Size = UDim2.new(0, 200, 0, 30)
Title.Font = Enum.Font.Cartoon
Title.Text = "SwelHub Ex v1"
Title.TextColor3 = Color3.fromRGB(0, 0, 0)
Title.TextSize = 24,000
Title.TextXAlignment = Number.Text alignment.Left

Text box.Parent = Frame
Text box.BackgroundColor3 = Color3.STARTRGB(255, 255, 255)
Text box.Position = UDım2.new(0, 10, 0, 35)
Text box.Size = UDim2.new(0, 280, 0, 190)
Text box.Font = Numero.Font type.Code
Text box.PlaceholderText = "Code is written here.."
Text box.Text = ""
Text box.TextColor3 = Color3.BEGINNINGRGB(0, 0, 0)
Text box.Text size = 14,000
Text box.TextWrapped = true
Text box.TextYAlignment = Number.Text alignment.Top
Text box.ClearTextOnFocus = false
Text box.Multiline = true

ExecuteButton.Name = "Execute Button"
Run the button.Parent = Frame
Run the button.BackgroundColor3 = Color3.FromGB (200, 200, 200)
Activate the button.Position = UDım2.new(0, 300, 0, 35)
Activate the button.Size = UDım2.new(0, 80, 0, 40)
Activate the button.Font = Numero.Font type.Sourcesansbold
Activate the button.Text = "EXE"
ExecuteButton.TextColor3 = Color3.fromRGB(0, 0, 0)
ExecuteButton.TextSize = 20.000

ClearButton.Name = "ClearButton"
ClearButton.Parent = Frame
ClearButton.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
ClearButton.Position = UDim2.new(0, 300, 0, 90)
ClearButton.Size = UDim2.new(0, 80, 0, 40)
ClearButton.Font = Enum.Font.SourceSansBold
ClearButton.Text = "CLEAR"
ClearButton.TextColor3 = Color3.fromRGB(0, 0, 0)
ClearButton.TextSize = 20.000

-- EXE button function
ExecuteButton.MouseButton1Click:Connect(function()
    local code = TextBox.Text
    if code and code ~= "" then
        local success, err = pcall(function()
            loadstring(code)()
        end)
        if not success then
            warn("Script Error:", err)
        end
    end
end)

-- CLEAR button function
ClearButton.MouseButton1Click:Connect(function()
    TextBox.Text= ""
end)