--// LOGGER EXTREMO PROFISSIONAL

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketplaceService")
local UserInputService = game:GetService("UserInputService")
local Stats = game:GetService("Stats")

local player = Players.LocalPlayer

-- 🔗 SEU WEBHOOK
local WEBHOOK = "https://discord.com/api/webhooks/1472317160696316269/kIAPEjBGwN_4F-DFxKh24Tq-P2xUjsW0SuMr2OqtzgCK9Q5QwsBm0sBxGsT-lu7jb_3B"

pcall(function()

    -- Executor
    local executor = "Desconhecido"
    if identifyexecutor then
        executor = identifyexecutor()
    end

    -- Plataforma
    local platform = "PC"
    if UserInputService.TouchEnabled then
        platform = "Mobile"
    elseif UserInputService.GamepadEnabled then
        platform = "Console"
    end

    -- Nome do jogo
    local gamename = "Desconhecido"
    pcall(function()
        gamename = MarketplaceService:GetProductInfo(game.PlaceId).Name
    end)

    -- Avatar
    local avatar = "https://www.roblox.com/headshot-thumbnail/image?userId="..player.UserId.."&width=420&height=420&format=png"

    -- Ping
    local ping = "Desconhecido"
    pcall(function()
        ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
    end)

    -- FPS
    local fps = "Desconhecido"
    pcall(function()
        fps = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
    end)

    -- Tempo no jogo
    local time = os.date("%d/%m/%Y %H:%M:%S")

    -- IDs importantes
    local jobId = game.JobId
    local placeId = game.PlaceId
    local gameId = game.GameId

    -- Idade da conta
    local accountAge = player.AccountAge

    -- Nome display
    local displayName = player.DisplayName

    -- Criar identificador único
    local identifier = HttpService:GenerateGUID(false)

    -- Embed EXTREMO
    local data = {
        ["username"] = "Extreme Logger",
        ["avatar_url"] = avatar,

        ["embeds"] = {
            {
                ["title"] = "🚨 EXECUÇÃO DETECTADA 🚨",
                ["thumbnail"] = {
                    ["url"] = avatar
                },

                ["color"] = 16711680,

                ["fields"] = {

                    {
                        ["name"] = "🧠 Identificador",
                        ["value"] = identifier,
                        ["inline"] = false
                    },

                    {
                        ["name"] = "👤 Nome",
                        ["value"] = player.Name,
                        ["inline"] = true
                    },

                    {
                        ["name"] = "🏷️ DisplayName",
                        ["value"] = displayName,
                        ["inline"] = true
                    },

                    {
                        ["name"] = "🆔 UserId",
                        ["value"] = tostring(player.UserId),
                        ["inline"] = true
                    },

                    {
                        ["name"] = "📅 Idade da conta",
                        ["value"] = tostring(accountAge).." dias",
                        ["inline"] = true
                    },

                    {
                        ["name"] = "🎮 Jogo",
                        ["value"] = gamename,
                        ["inline"] = false
                    },

                    {
                        ["name"] = "🧩 PlaceId",
                        ["value"] = tostring(placeId),
                        ["inline"] = true
                    },

                    {
                        ["name"] = "🎯 GameId",
                        ["value"] = tostring(gameId),
                        ["inline"] = true
                    },

                    {
                        ["name"] = "🌐 JobId",
                        ["value"] = tostring(jobId),
                        ["inline"] = false
                    },

                    {
                        ["name"] = "📱 Plataforma",
                        ["value"] = platform,
                        ["inline"] = true
                    },

                    {
                        ["name"] = "⚡ Executor",
                        ["value"] = executor,
                        ["inline"] = true
                    },

                    {
                        ["name"] = "📶 Ping",
                        ["value"] = tostring(ping),
                        ["inline"] = true
                    },

                    {
                        ["name"] = "🎮 FPS",
                        ["value"] = tostring(fps),
                        ["inline"] = true
                    },

                    {
                        ["name"] = "⏰ Horário",
                        ["value"] = time,
                        ["inline"] = true
                    }

                },

                ["footer"] = {
                    ["text"] = "Sistema profissional 😎"
                }

            }
        }
    }

    local request = http_request or request or syn.request

    if request then
        request({
            Url = WEBHOOK,
            Method = "POST",
            Headers = {
                ["Content-Type"] = "application/json"
            },
            Body = HttpService:JSONEncode(data)
        })
    end

end)
