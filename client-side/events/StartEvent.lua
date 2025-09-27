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

RegisterNetEvent('dodotransportes:initService')
AddEventHandler('dodotransportes:initService',function(source,args,rawCommand)

    if vSERVER.verifyTimeout() and not inroute then
        TriggerEvent("Notify","verde","Você iniciou o trabalho, pegue o caminhão ao lado para iniciar.", 5000)
        inroute = true
        TriggerEvent('dodotransportes:initTruck',source)
    end
end)