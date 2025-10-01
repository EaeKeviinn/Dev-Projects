DeliverCoordinates = { -- Coordinates for delivery
    vec3(375.85, 334.23, 103.57),
    vec3(26.33,-1338.93,29.5),
    vec3(-3047.46,583.67,7.91),
    vec3(-3250.46,1002.56,12.84),
    vec3(1733.27,6421.87,35.04),
    vec3(1957.61,3748.22,32.35),
    vec3(2671.57,3284.94,55.25),
    vec3(548.33,2662.81,42.16),
    vec3(2548.93,382.96,108.63)
}

ReturnCoord = { vec3(156.99,-3211.75,7.03) } -- Return coordinates after delivery

BlipCall = { vec3(156.99,-3211.75,7.03) } -- Blip where the job will be spotted
TimeFinish = 900000 -- Time to finish the blip call (in milliseconds) [default 15 minutes]
TimeToCall = 1800000 -- Time to wait until a new call can be made (in milliseconds) [default 30 minutes]
Value = math.random(1200,2800) -- Value for each delivery
FiscalNote = "contract" -- Item for finish the job
CashItem = "dollars" -- Cash Item from Framework


-- dodotransportes:verifyNote -- Event for finish the job "Entregar Nota"
-- dodotransportes:initService -- Event to start the job "Iniciar Serviço"