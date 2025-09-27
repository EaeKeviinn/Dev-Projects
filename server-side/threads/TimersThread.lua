----------------------------------------------------
-- Bind & Tunnel connections
----------------------------------------------------
local Tunnel = module("vrp","lib/Tunnel")
vCLIENT = Tunnel.getInterface("dodotransportes")
----------------------------------------------------
local timers = TimeToCall

Citizen.CreateThread(function()
	while true do
		Citizen.Wait(1000)
		if timers > 0 then
			timers = timers - 1000
		end
        if timers == 0 then
            vCLIENT.notifyService(-1)
            Wait(TimeFinish)
            timers = TimeToCall
        end
	end
end)

function Mrcs.verifyTimeout()
    local user_id = vRP.Passport(source)
    if user_id then 

        if timers > 0 then
            TriggerClientEvent("Notify",source,"vermelho","O emprego está fechado para motoristas, aguarde um novo anúncio.", 6000)
            return false
        else
            return true
        end
    end
end