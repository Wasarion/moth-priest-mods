Scriptname MPM_MQ_PorchScript extends ObjectReference
{29 Dec: puts the library's door, the lamp and Jodanya's marker in the lighthouse's porch
in saves made before that day. A save keeps the place of a lasting (persistent) object
the player has been near, so there they still stood at the old rock and the porch was empty.
31 Dec: the door moved into its wall and the lamp 11 up, so this also helps saves made between
those two days (that is why Place looks at the height too).
In a new game they stand right already, and nothing happens. It sits on the lamp's trigger box.}

ObjectReference Property MPM_MQ_LibraryDoorOutside Auto
ObjectReference Property MPM_MQ_Lamp Auto
ObjectReference Property MPM_MQ_JodanyaDoorMarker Auto

; OnInit: a save made in this place, where the box is there already.
Event OnInit()
	PutRight()
EndEvent

Event OnCellAttach()
	PutRight()
EndEvent

; The numbers are the places in the plugin (library.md, "The new entrance").
Function PutRight()
	Place(MPM_MQ_LibraryDoorOutside, -47824.0, 128363.0, -13534.0, 180.0)
	Place(MPM_MQ_Lamp, -47830.0, 128480.0, -13371.0, 0.0)
	Place(MPM_MQ_JodanyaDoorMarker, -47775.0, 128515.0, -13533.0, 300.0)
EndFunction

; Not named x, y and z: every ObjectReference has properties X, Y and Z (its own place), and the
; compiler takes those instead of an input with the same name.
Function Place(ObjectReference thing, Float toX, Float toY, Float toZ, Float turn)
	If Math.abs(thing.GetPositionX() - toX) + Math.abs(thing.GetPositionY() - toY) + Math.abs(thing.GetPositionZ() - toZ) > 10.0
		thing.SetPosition(toX, toY, toZ)
	EndIf
	; Just after the place loads a SetAngle does nothing, so turn it until it has turned (10 seconds at most).
	Int tries = 0
	While Math.abs(thing.GetAngleZ() - turn) > 5.0 && tries < 20
		thing.SetAngle(0.0, 0.0, turn)
		Utility.Wait(0.5)
		tries += 1
	EndWhile
EndFunction
