--This script is only used as a "planner" for the player controls or as what it does.--

--//IMPORTANT//--
playerscriptcaller.lua - This scripts calls the otherscripts as theres some logic that needs to be taken

--Player scripts--
plrcameracontroller.lua -- controls the camera
plrhealthbar.lua - literally in its name
plrwatermovement.lua - this script activates when the player is in water
plrgroundmovement.lua - this script activates when the player is out of water
plrremmainingairbar.lua - the bar that checks how long you can stay out of air for before you die
statemachine.lua -decides whether ur in water or on ground

--Sword Scripts--
swordmovement.lua - this is the script that is used when the player wants to move the sword in the mouth
swordvelocitychecker.lua - this script checks whether the sword meets the required speed to perform a PARRY

Code Order(aka what should be with what)
--plrscriptcaller.lua(DONE)
--plrcameracontroller.lua(DONE)
--plr water movement (DONE) UNTESTED
--plr ground movement(on ITT)
--statemachine.lua(DONE)
--sword movement(ON ITT)
--plr remaining air bar
--plr remaining healthbar(js copy and paste aftr im done)
--sword velocity checker(easy but wont have a use till i make enemies)

hours spent:2hrs

MADE BY J4Y
