----------------------------------------------------
-- Proxy Connection with vrp system
----------------------------------------------------
local Tunnel = module("vrp","lib/Tunnel")
local Proxy = module("vrp","lib/Proxy")
vRP = Proxy.getInterface("vRP")
----------------------------------------------------
-- Bind & Tunnel connections
----------------------------------------------------
Mrcs = {}
Tunnel.bindInterface("dodotransportes",Mrcs)
vSERVER = Tunnel.getInterface("dodotransportes")
vRPserver = Tunnel.getInterface("vRP")
vCORE = Tunnel.getInterface("dodotransportes")
----------------------------------------------------

RegisterNetEvent('dodotransportes:verifyNote')
AddEventHandler('dodotransportes:verifyNote',function(source,args,rawCommand)
    
    if not inroute then
        TriggerEvent("Notify","vermelho","Você não está em rota de entrega.", 5000)
    else
        if not vSERVER.verifyNote() then
            return
        else
            vSERVER.stopService(source)
            inroute = false
            Selected = 0
            RemoveBlip(blips)
        end
    end
end)