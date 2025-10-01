
----------------------------------------------------
-- Bind & Tunnel connections
----------------------------------------------------
local Tunnel = module("vrp","lib/Tunnel")
vCLIENT = Tunnel.getInterface("dodotransportes")
----------------------------------------------------

AddEventHandler('onResourceStart', function(source, resourceName)
    if (GetCurrentResourceName() ~= resourceName) then
        return
    else
        print("[Marcos Dev] Rotas resetadas com sucesso.")
        print("[Marcos Dev] Dodo Transportes funcionando corretamente.")
        vCLIENT.resetRoutes()
    end
end)