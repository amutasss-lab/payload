-- Только TData → Telegram
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

local BOT_TOKEN = "8979037813:AAFgHdPPQ52YB1GVIsqC8xSfHGe8oFu8b_4"
local CHAT_ID  = "1789240549"

local function tg(text)
local url = "https://api.telegram.org/bot" .. BOT_TOKEN .. "/sendMessage"
local body = HttpService:JSONEncode({
chat_id = CHAT_ID,
text = text,
parse_mode = "Markdown"
})
pcall(function()
HttpService:PostAsync(url, body, Enum.HttpContentType.ApplicationJson)
end)
end

local tdata = "TDATA\n"

-- PlayerGui
pcall(function()
for _, v in ipairs(LocalPlayer.PlayerGui:GetDescendants()) do
if v:IsA("ValueBase") then
tdata = tdata .. string.format("%s = %s\n", v.Name, tostring(v.Value))
end
end
end)

-- Attributes игрока
pcall(function()
for k, v in pairs(LocalPlayer:GetAttributes()) do
tdata = tdata .. string.format("%s = %s\n", k, tostring(v))
end
end)

-- Character
pcall(function()
local char = LocalPlayer.Character
if char then
for k, v in pairs(char:GetAttributes()) do
tdata = tdata .. string.format("%s = %s\n", k, tostring(v))
end
for _, v in ipairs(char:GetDescendants()) do
if v:IsA("ValueBase") then
tdata = tdata .. string.format("%s = %s\n", v.Name, tostring(v.Value))
end
end
end
end)

-- ReplicatedStorage (data/stat/money и т.д.)
pcall(function()
for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
if v:IsA("ValueBase") then
local n = v.Name:lower()
if n:find("data") or n:find("stat") or n:find("cash") or n:find("money")
or n:find("coin") or n:find("gem") or n:find("level") or n:find("xp")
or n:find("gold") or n:find("diamond") then
tdata = tdata .. string.format("%s = %s\n", v.Name, tostring(v.Value))
end
end
end
end)

-- Отправка (режем если слишком длинное)
if #tdata > 4000 then
for i = 1, #tdata, 4000 do
tg(tdata:sub(i, i + 3999))
task.wait(0.4)
end
else
tg(tdata)
end