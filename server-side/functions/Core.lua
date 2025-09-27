----------------------------------------------------
-- Bind & Tunnel connections
----------------------------------------------------
local Tunnel = module("vrp","lib/Tunnel")
local Proxy = module("vrp","lib/Proxy")
vRP = Proxy.getInterface("vRP")
----------------------------------------------------
Mrcs = {}
Tunnel.bindInterface("dodotransportes",Mrcs)---------------------------------------------------- -- Bind & Tunnel connections ---------------------------------------------------- local Tunnel = module("vrp","lib/Tunnel") vCLIENT = Tunnel.getInterface("dodotransportes") ---------------------------------------------------- local timers = 3000 --3600000 Citizen.CreateThread(function() while true do Citizen.Wait(1000) if timers > 0 then timers = timers - 1000 end if timers == 0 then local source = source vCLIENT.notifyService(-1) Wait(900000) timers = 3600000 end end end) function Mrcs.verifyTimeout() local user_id = vRP.Passport(source) if user_id then if timers > 0 then TriggerClientEvent("Notify",source,"vermelho","O emprego está fechado para motoristas, aguarde um novo anúncio.", 6000) return false else return true end end end
vCLIENT = Tunnel.getInterface("dodotransportes")

----------------------------------------------------

function Mrcs.verifyNote()
    local user_id = vRP.Passport(source)
    if user_id then
        local consult = {}
        consult = vRP.InventoryItemAmount(user_id,FiscalNote)
        if consult[1] < 1 then
            TriggerClientEvent("Notify",source,"amarelo","Você não possui a nota fiscal.", 4500)
            return false
        else
            return true
        end
    end
end

function Mrcs.stopService()
    local user_id = vRP.Passport(source)
    if user_id then
        vRP.TakeItem(user_id,FiscalNote,1,true)
        vRP.GenerateItem(user_id,CashItem,Value,true)
        TriggerClientEvent("Notify",source,"amarelo","Emprego finalizado, você recebeu $"..Value.." pelo serviço.", 4500)
    end
end

function Mrcs.sellBox()
    local user_id = vRP.Passport(source)
    if user_id then
        vRP.GenerateItem(user_id,FiscalNote,1,true)
        TriggerClientEvent('Notify',source,"amarelo","Agora leve esta nota fiscal para seu chefe para receber seu salário.", 10000)
        return true
    end
end