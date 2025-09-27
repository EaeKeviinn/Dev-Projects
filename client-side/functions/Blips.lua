----------------------------------------------------
-- Blips
----------------------------------------------------
function CallBlip()
    blip = AddBlipForCoord(BlipCall[1],BlipCall[2],BlipCall[3])
    SetBlipSprite(blip,161)
    SetBlipAsShortRange(blip,true)
    SetBlipColour(blip,2)
    SetBlipScale(blip,0.7)
    BeginTextCommandSetBlipName("STRING")
    EndTextCommandSetBlipName(blip)
end

function CreateBlip2(x,y,z)
	blips = AddBlipForCoord(x,y,z)
	SetBlipSprite(blips,501)
	SetBlipColour(blips,2)
	SetBlipScale(blips,0.4)
	SetBlipAsShortRange(blips,false)
	SetBlipRoute(blips,true)
	BeginTextCommandSetBlipName("STRING")
	AddTextComponentString("Entrega de Mercadoria")
	EndTextCommandSetBlipName(blips)
end

function CreateBlip(x,y,z)
	if DoesBlipExist(blips) then
		RemoveBlip(blips)
		blips = nil
	end

    blips = AddBlipForCoord(x,y,z)
    SetBlipSprite(blips,501)
	SetBlipColour(blips,2)
	SetBlipScale(blips,0.4)
	SetBlipAsShortRange(blips,false)
	SetBlipRoute(blips,true)
	BeginTextCommandSetBlipName("STRING")
	AddTextComponentString("Entrega de Nota Fiscal")
	EndTextCommandSetBlipName(blips)
end
----------------------------------------------------
-- Drawers
----------------------------------------------------
function drawTxt(text,font,x,y,scale,r,g,b,a)
	SetTextFont(font)
	SetTextScale(scale,scale)
	SetTextColour(r,g,b,a)
	SetTextOutline()
	SetTextCentre(1)
	SetTextEntry("STRING")
	AddTextComponentString(text)
	DrawText(x,y)
end

function drawTxt2(text,font,x,y,scale,r,g,b,a)
	SetTextFont(font)
	SetTextScale(scale,scale)
	SetTextColour(r,g,b,a)
	SetTextOutline()
	SetTextCentre(1)
	SetTextEntry("STRING")
	AddTextComponentString(text)
	DrawText(x,y)
end

function DrawText3D(x,y,z,text)
	local onScreen,_x,_y = GetScreenCoordFromWorldCoord(x,y,z)

	if onScreen then
		BeginTextCommandDisplayText("STRING")
		AddTextComponentSubstringKeyboardDisplay(text)
		SetTextColour(255,255,255,150)
		SetTextScale(0.35,0.35)
		SetTextFont(4)
		SetTextCentre(1)
		EndTextCommandDisplayText(_x,_y)

		local width = string.len(text) / 160 * 0.45
		DrawRect(_x,_y + 0.0125,width,0.03,38,42,56,200)
	end
end