Scriptname MPM_MQ_KagrBtharScript extends Quest
{Kagr-Bthar, the Dwemer ruin below Broken Helm Hollow (The Last Dusk, Part H, stages 90 to 97), on the
quest MPM_MQ_KagrBthar. This quest holds the ruin's aliases: the outside door, and Ra'veni, whose alias
gives the game's own dead Khajiit his name. MPM_MQ_PlayerAliasScript starts it and calls Begin() once
stage 85 is done (the player has the lexicon). Vanilla only (no SKSE).}

ReferenceAlias Property OutsideDoor Auto
{The door in the rock beside the falls.}

ReferenceAlias Property Waterfall Auto
{The Main Quest's alias for the markers of objectives 85 and 90. Stage 85 points it at a marker of the
game's near the falls.}


; Called right after Start().
Function Begin()
	Waterfall.ForceRefTo(OutsideDoor.GetReference())
EndFunction
