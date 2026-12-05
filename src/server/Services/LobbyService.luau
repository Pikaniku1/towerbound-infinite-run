--!strict
local Players = game:GetService("Players")

local LobbyService = {}

function LobbyService.init(remotes)
    remotes.LobbyStatusRequest.OnServerEvent:Connect(function(player: Player, payload: unknown)
        if typeof(payload) ~= "string" then
            warn(("[LobbyService] %s sent invalid lobby payload"):format(player.Name))
            return
        end

        if payload ~= "Ping" then
            warn(("[LobbyService] %s sent unknown lobby action: %s"):format(player.Name, tostring(payload)))
            return
        end

        local message = ("Lobby siap. Selamat datang, %s! (Pemain aktif: %d)"):format(
            player.DisplayName,
            #Players:GetPlayers()
        )

        print(("[LobbyService] Lobby ping from %s (%d)"):format(player.Name, player.UserId))
        remotes.LobbyStatusResponse:FireClient(player, message)
    end)

    Players.PlayerAdded:Connect(function(player: Player)
        print(("[LobbyService] Player joined lobby: %s (%d)"):format(player.Name, player.UserId))
    end)

    print("[LobbyService] Ready")
end

return LobbyService
