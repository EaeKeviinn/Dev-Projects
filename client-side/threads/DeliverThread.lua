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
local InRoute = false
local idle = 0
local blips = false
local drivingStyle = normal

local WaitTimeout = 500

function initthread()
    Citizen.CreateThread(function()
        while true do
            local coords = GetEntityCoords(ped)
            local x,y,z = table.unpack(coords)

            if not InRoute and not Picked then
                return
            end
            local distance = GetDistanceBetweenCoords(DeliverCoordinates[Selected][1],DeliverCoordinates[Selected][2],DeliverCoordinates[Selected][3],x,y,z,true)
            if distance <= 10 then
                WaitTimeout = 5
                DrawText3D(DeliverCoordinates[Selected][1],DeliverCoordinates[Selected][2],DeliverCoordinates[Selected][3],"~g~E~aw~  ENTREGAR")
                if IsControlJustPressed(1,38) then
                    deliverBox()
                end
            end
            Citizen.Wait(WaitTimeout)
        end
    end)
end