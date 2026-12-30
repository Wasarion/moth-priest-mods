Scriptname MPM_MQ_LibraryPlacesScript extends ObjectReference
{29 Dec: puts the beds, the markers and the door in the larger library in their places in saves made in the
old, small one. A save keeps the place of a lasting (persistent) object the player has been near.
In a new game they stand right already, and nothing happens. It sits on a marker in the middle of the hall.}

ObjectReference Property MPM_MQ_LibraryDoorInside Auto
ObjectReference Property MPM_MQ_JodanyaBed Auto
ObjectReference Property MPM_MQ_LunaBed Auto
ObjectReference Property MPM_MQ_LibraryGuestBedRef Auto
ObjectReference Property MPM_MQ_LibraryFloorMarker Auto
ObjectReference Property MPM_MQ_OpenBooks Auto
ObjectReference Property MPM_MQ_BookMarker1 Auto
ObjectReference Property MPM_MQ_BookMarker2 Auto
ObjectReference Property MPM_MQ_BookMarker3 Auto

; OnInit: a save made in this place.
Event OnInit()
	PutRight()
EndEvent

Event OnCellAttach()
	PutRight()
EndEvent

; The numbers are the places in the plugin (library.md, "The larger library").
Function PutRight()
	Place(MPM_MQ_LibraryFloorMarker, 1104.0, 420.0, 1.0, 0.0)
	Place(MPM_MQ_BookMarker1, 930.0, 450.0, 1.0, 90.0)
	Place(MPM_MQ_BookMarker2, 1278.0, 450.0, 1.0, 270.0)
	Place(MPM_MQ_BookMarker3, 1104.0, 240.0, 1.0, 180.0)
	Place(MPM_MQ_OpenBooks, 1104.0, 208.0, 150.0, 0.0)
	Place(MPM_MQ_LibraryDoorInside, 98.0, -528.0, 992.0, 270.0)
	Place(MPM_MQ_JodanyaBed, 644.0, 1538.0, 1.0, 180.0)
	Place(MPM_MQ_LunaBed, 1564.0, 1538.0, 1.0, 180.0)
	Place(MPM_MQ_LibraryGuestBedRef, 644.0, 1250.0, 1.0, 180.0)
EndFunction

; Not named x, y and z: every ObjectReference has properties X, Y and Z (its own place), and the
; compiler takes those instead of an input with the same name.
Function Place(ObjectReference thing, Float toX, Float toY, Float toZ, Float turn)
	If Math.abs(thing.GetPositionX() - toX) + Math.abs(thing.GetPositionY() - toY) + Math.abs(thing.GetPositionZ() - toZ) > 10.0
		thing.SetPosition(toX, toY, toZ)
	EndIf
	; Just after the place loads a SetAngle does nothing, so turn it until it has turned (5 seconds at most).
	Int tries = 0
	While Off(thing.GetAngleZ(), turn) > 5.0 && tries < 10
		thing.SetAngle(0.0, 0.0, turn)
		Utility.Wait(0.5)
		tries += 1
	EndWhile
EndFunction

; Between two directions: 359 and 1 are 2 apart.
Float Function Off(Float one, Float other)
	Float apart = Math.abs(one - other)
	If apart > 180.0
		Return 360.0 - apart
	EndIf
	Return apart
EndFunction
