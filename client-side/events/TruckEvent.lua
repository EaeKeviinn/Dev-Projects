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
local ped = PlayerPedId()
local user_id = PlayerId()

RegisterNetEvent('dodotransportes:initTruck')
AddEventHandler('dodotransportes:initTruck',function(plate)
    Selected = math.random(#DeliverCoordinates)
    CreateBlip2(DeliverCoordinates[Selected][1],DeliverCoordinates[Selected][2],DeliverCoordinates[Selected][3])
    TriggerEvent("Notify","verde","Vá para a localização no seu GPS e entregue a mercadoria.", 25000)
    InRoute = true
    Picked = true
    initthread(InRoute,Picked,Selected)
end)