----------------------------------------------------
-- Bind & Tunnel connections
----------------------------------------------------
local Tunnel = module("vrp","lib/Tunnel")
local Proxy = module("vrp","lib/Proxy")
vRP = Proxy.getInterface("vRP")
----------------------------------------------------
Mrcs = {}
Tunnel.bindInterface("dodotransportes",Mrcs)
vSERVER = Tunnel.getInterface("dodotransportes")
----------------------------------------------------
local ped = PlayerPedId()


function Mrcs.resetRoutes()
    inroute = false
    Picked = false
end

function deliverBox()
    FreezeEntityPosition(ped,true)
    TriggerEvent("Progress","Entregando",10000)
    ExecuteCommand("e caixa")
    Picked = false
    SetTimeout(10000,function()
        ClearPedTasks(ped)
        FreezeEntityPosition(ped,false)

        if vSERVER.sellBox() then
            CreateBlip(ReturnCoord[1],ReturnCoord[2],ReturnCoord[3])
            ExecuteCommand("Cancel")
            
            TriggerEvent("Notify","verde","Leve a nota fiscal para o seu chefe para receber seu pagamento.", 10000)
        end
    end)
end

function Mrcs.notifyService()
    TriggerEvent("Notify","amarelo","Dodo Transportes está solicitando motoristas, vá até o local trabalhar!",120000)
    TriggerEvent("sounds:source","beep",0.5)
    CallBlip()
   
    SetTimeout(TimeFinish,function()
    RemoveBlip(blip)
    end)
end