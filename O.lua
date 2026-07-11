local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Sunucu ve istemci arası haberleşme için event
local event = Instance.new("RemoteEvent", ReplicatedStorage)
event.Name = "MoneyEvent"

-- Oyuncu girdiğinde para sistemini kur
Players.PlayerAdded:Connect(function(player)
	local leaderstats = Instance.new("Folder", player)
	leaderstats.Name = "leaderstats"
	local money = Instance.new("IntValue", leaderstats)
	money.Name = "Money"
	money.Value = 0

	-- Oyuncunun ekranına GUI'yi otomatik gönder
	local screenGui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
	local frame = Instance.new("Frame", screenGui)
	frame.Size = UDim2.new(0, 200, 0, 100)
	frame.Position = UDim2.new(0.5, -100, 0.5, -50)

	local textBox = Instance.new("TextBox", frame)
	textBox.Size = UDim2.new(1, 0, 0.5, 0)
	textBox.PlaceholderText = "Miktar gir..."
	textBox.Name = "ParaMiktariGir"

	local button = Instance.new("TextButton", frame)
	button.Size = UDim2.new(1, 0, 0.5, 0)
	button.Position = UDim2.new(0, 0, 0.5, 0)
	button.Text = "Parayı Güncelle"

	-- Butona basılınca çalışacak istemci kodunu butona ekle
	local localScript = Instance.new("LocalScript", button)
	localScript.Source = [[
		local remote = game.ReplicatedStorage:WaitForChild("MoneyEvent")
		script.Parent.MouseButton1Click:Connect(function()
			local miktar = tonumber(script.Parent.Parent.ParaMiktariGir.Text)
			if miktar then
				remote:FireServer(miktar)
			end
		end)
	]]
end)

-- Sunucuda parayı değiştir
event.OnServerEvent:Connect(function(player, miktar)
	if player:FindFirstChild("leaderstats") and player.leaderstats:FindFirstChild("Money") then
		player.leaderstats.Money.Value = miktar
	end
end)
