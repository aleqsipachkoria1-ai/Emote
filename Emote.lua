local player = game.Players.LocalPlayer

-- Создаем GUI
local gui = Instance.new("ScreenGui")
gui.Parent = game.CoreGui

local openButton = Instance.new("TextButton")
openButton.Parent = gui
openButton.Size = UDim2.new(0, 120, 0, 50)
openButton.Position = UDim2.new(0, 20, 0, 100)
openButton.Text = "Emotes"

local frame = Instance.new("Frame")
frame.Parent = gui
frame.Size = UDim2.new(0, 150, 0, 220)
frame.Position = UDim2.new(0, 20, 0, 160)
frame.Visible = false

-- Список эмоций
local emotes = {
	"wave",
	"cheer",
	"dance",
	"dance2",
	"dance3",
	"laugh",
	"point",
	"sit"
}

-- Открытие/закрытие меню
openButton.MouseButton1Click:Connect(function()
	frame.Visible = not frame.Visible
end)

-- Создаем кнопки эмоций
for i, emoteName in ipairs(emotes) do
	local btn = Instance.new("TextButton")
	btn.Parent = frame
	btn.Size = UDim2.new(1, 0, 0, 25)
	btn.Position = UDim2.new(0, 0, 0, (i - 1) * 27)
	btn.Text = emoteName

	btn.MouseButton1Click:Connect(function()
		game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.SayMessageRequest:FireServer("/e "..emoteName, "All")
	end)
end
