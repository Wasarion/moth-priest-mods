Scriptname MPM_MQ_LookItUpScript extends Quest
{Look It Up, the Index's power (The Last Dusk, piece I3), on the small quest MPM_MQ_LookItUp.
LookUp points a quest marker at the nearest hidden treasure the player hasn't been led to: the chests of
the game's own treasure maps, each with a marker of ours beside it (so no vanilla chest is changed). Once
the player stands there, the objective is done and that treasure is off the list. Used again before that,
it looks for the nearest once more. When none is left, a line says so.
Vanilla only (no SKSE).}

ObjectReference[] Property Treasures Auto
{Our markers, one beside each chest. All in the Tamriel worldspace.}

ReferenceAlias Property Treasure Auto
{What the objective points at. Optional, empty at first.}

Message Property MPM_MQ_LookItUpNothingMessage Auto
{"The index has nothing more to show you."}

Worldspace Property Tamriel Auto
{The game's outdoor world.}

Float Property ThereDistance = 500.0 Auto
{Nearer than this, the player has found it.}

Int Property TreasureObjective = 10 Auto

; Which treasures the player has been led to.
Bool[] bFound
; The one the marker points at, or -1.
Int iNow = -1


; The power calls this.
Function LookUp()
	If !bFound
		bFound = New Bool[32]
	EndIf
	Int next = Nearest()
	If next < 0
		MPM_MQ_LookItUpNothingMessage.Show()
		Return
	EndIf
	iNow = next
	SetObjectiveDisplayed(TreasureObjective, False)
	SetObjectiveCompleted(TreasureObjective, False)
	Treasure.ForceRefTo(Treasures[next])
	SetObjectiveDisplayed(TreasureObjective, True, True)
	RegisterForSingleUpdate(5.0)
EndFunction


; The nearest one not found yet, or -1. Indoors and in other worlds nothing can be measured: then the first
; on the list. Compares squares, on the map only, without asking for a root.
Int Function Nearest()
	Actor player = Game.GetPlayer()
	Bool outside = player.GetWorldSpace() == Tamriel
	Int best = -1
	Float bestSquare = 0.0
	Int i = 0
	While i < Treasures.Length
		If !bFound[i]
			If !outside
				Return i
			EndIf
			Float dx = (Treasures[i].GetPositionX() - player.GetPositionX()) / 1000.0
			Float dy = (Treasures[i].GetPositionY() - player.GetPositionY()) / 1000.0
			Float square = dx * dx + dy * dy
			If best < 0 || square < bestSquare
				best = i
				bestSquare = square
			EndIf
		EndIf
		i += 1
	EndWhile
	Return best
EndFunction


Event OnUpdate()
	If iNow < 0
		Return
	EndIf
	Actor player = Game.GetPlayer()
	If player.GetWorldSpace() == Tamriel && player.GetDistance(Treasures[iNow]) < ThereDistance
		bFound[iNow] = True
		iNow = -1
		SetObjectiveCompleted(TreasureObjective)
		Return
	EndIf
	RegisterForSingleUpdate(5.0)
EndEvent
