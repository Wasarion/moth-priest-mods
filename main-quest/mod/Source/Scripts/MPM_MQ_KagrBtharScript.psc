Scriptname MPM_MQ_KagrBtharScript extends Quest
{Kagr-Bthar, the Dwemer ruin below Broken Helm Hollow (The Last Dusk, Part H, stages 90 to 97), on the
quest MPM_MQ_KagrBthar. This quest holds the ruin's aliases: the outside door, Kota-Wasseek's journal, the
way to the deepest room, and Ra'veni, whose alias gives the game's own dead Khajiit his name. MPM_MQ_PlayerAliasScript starts it and calls Begin() once
stage 85 is done (the player has the lexicon). Vanilla only (no SKSE).}

ReferenceAlias Property OutsideDoor Auto
{The door in the rock beside the falls.}

ReferenceAlias Property Journal Auto
{Kota-Wasseek's journal on her desk.}

ReferenceAlias Property DeepRoom Auto
{The marker in the deepest room, where the Scroll is.}

ReferenceAlias Property Waterfall Auto
{The Main Quest's alias for the markers of objectives 85 to 93. Stage 85 points it at a marker of the
game's near the falls.}


; Called right after Start().
Function Begin()
	Waterfall.ForceRefTo(OutsideDoor.GetReference())
EndFunction


; Stage 91, called by the Main Quest: the player stands in Kota-Wasseek's doorway.
Function AtHerRoom()
	Waterfall.ForceRefTo(Journal.GetReference())
EndFunction


; Stage 93, called by the Main Quest: the player has read her journal.
Function ToTheScroll()
	Waterfall.ForceRefTo(DeepRoom.GetReference())
EndFunction


; Stage 97, called by the Main Quest: the player has the Scroll and should leave the ruin.
Function ToTheWayOut()
	Waterfall.ForceRefTo(OutsideDoor.GetReference())
EndFunction
