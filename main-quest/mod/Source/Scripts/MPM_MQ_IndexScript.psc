Scriptname MPM_MQ_IndexScript extends Quest
{The black book Index of Lost Things pulls the player into the Hall of Pinned Moths, and brings the
player back (The Last Dusk, piece F3, stage 72).
The same steps, effects and order as Dragonborn's Black Books, in our own code: the game's own script
only works on Solstheim, and belongs to Dragonborn's quest.
Outside the Hall the book pulls the player in, from stage 70 until stage 75. In the Hall it brings the
player back to where it was read. After stage 75 it opens as a normal book.
I1: from stage 100 (the player has the Scroll) until an ending begins it pulls again.
Every path that takes the controls away gives them back at the end of the same function.
Vanilla only (no SKSE).}

Quest Property MPM_MQ_Quest Auto
{The Main Quest.}

Location Property MPM_MQ_PinnedHallLocation Auto
{The Hall's own location: tells whether the player is in the Hall.}

ObjectReference Property MPM_MQ_PinnedHallMarker Auto
{Where the player arrives in the Hall.}

ObjectReference Property MPM_MQ_IndexReturnMarker Auto
{Moves to the player as the book pulls, and the way out leads to it. It starts by Urag's counter, so
there is a way out of the Hall even if the book never pulled the player in (the console's coc).}

Location Property DLC2ApocryphaLocation Auto
{Dragonborn's Apocrypha. Our book does nothing there, so it can't take the player out of the middle of
one of the game's own Black Books.}

Worldspace Property DLC2ApocryphaWorld Auto
{Dragonborn's Apocrypha, its outdoor part.}

Message Property DLC2BookFailureCombatMSG Auto
{"You can't read this while in combat."}

Message Property DLC2BookFailureGenericMSG Auto
{"You are unable to concentrate on what you're reading."}

Armor Property DLC2ApocryphaBookWarpArmor Auto
{The tentacles round the player.}

Idle Property IdleDLC2TentacleWarpBook Auto
{The player is pulled into the book.}

Sound Property OBJApocryphaBookTentaclesTamriel Auto
{The sound of the tentacles.}

ImageSpaceModifier Property DLC2ApocryphaBookEnter Auto
{The screen while the book pulls.}

ImageSpaceModifier Property DLC2ApocryphaBookExit Auto
{The screen on arriving in the Hall.}

ImageSpaceModifier Property DLC2ApocryphaRewardBookEnter Auto
{The screen as the player leaves the Hall.}

ImageSpaceModifier Property DLC2ApocryphaRewardBookExit Auto
{The screen as the player is back.}

ImageSpaceModifier Property FadeToBlackHoldImod Auto
{Black, while the player is moved.}

Int Property BookStage = 70 Auto
{The player has the book.}

Int Property HallStage = 72 Auto
{The player is in the Hall.}

Int Property WokeStage = 75 Auto
{It is over: from here on the book is only a book.}

; A reading is being handled. A second one in the meantime does nothing.
Bool bBusy = False


; The book calls this each time it is opened.
Function BookRead()
	If bBusy || !BookWorks()
		Return
	EndIf
	bBusy = True

	; Wait stands still while a menu is open, so this ends only once the book (and the pack it was
	; opened from) is closed: there is time to read.
	Utility.Wait(1.5)

	; Asked again: stage 75 may have come while the book was open.
	Actor player = Game.GetPlayer()
	If BookWorks() && MayGo(player)
		If player.IsInLocation(MPM_MQ_PinnedHallLocation)
			LeaveHall(player)
		Else
			EnterHall(player)
		EndIf
	EndIf

	bBusy = False
EndFunction


; The book pulls from stage 70 until stage 75, and again from stage 100 until an ending begins (110, 115 or
; 130). In the Hall it always works, so there is always a way out. The numbers from 100 on stand here, not in
; properties: a save keeps the properties this script had when the quest began.
Bool Function BookWorks()
	If Game.GetPlayer().IsInLocation(MPM_MQ_PinnedHallLocation)
		Return True
	EndIf
	If MPM_MQ_Quest.GetStageDone(100)
		Return !MPM_MQ_Quest.GetStageDone(110) && !MPM_MQ_Quest.GetStageDone(115) && !MPM_MQ_Quest.GetStageDone(130)
	EndIf
	Return MPM_MQ_Quest.GetStageDone(BookStage) && !MPM_MQ_Quest.GetStageDone(WokeStage)
EndFunction


; Is the player free to go? If not, the game's own message says so.
Bool Function MayGo(Actor player)
	If player.IsDead()
		Return False
	EndIf
	If player.IsInCombat()
		DLC2BookFailureCombatMSG.Show()
		Return False
	EndIf
	; Sitting counts riding too.
	If player.GetSitState() != 0 || !HasControls() || player.IsInLocation(DLC2ApocryphaLocation) || player.GetWorldspace() == DLC2ApocryphaWorld
		DLC2BookFailureGenericMSG.Show()
		Return False
	EndIf
	Return True
EndFunction


; Fast travel isn't asked about, as Survival Mode keeps it off all the time.
Bool Function HasControls()
	Return Game.IsMovementControlsEnabled() && Game.IsFightingControlsEnabled() && Game.IsActivateControlsEnabled() && Game.IsLookingControlsEnabled() && Game.IsMenuControlsEnabled() && Game.IsSneakingControlsEnabled()
EndFunction


Function TakeControls(Actor player)
	Bool drawn = player.IsWeaponDrawn()
	; Movement, fighting, camera switch, looking (kept), sneaking, menus, activating, journal.
	Game.DisablePlayerControls(True, True, True, False, True, True, True, True)
	If drawn
		; Time to put the weapon away.
		Utility.Wait(2.0)
	EndIf
EndFunction


Function GiveControls()
	Game.EnablePlayerControls(True, True, True, False, True, True, True, True)
EndFunction


Function EnterHall(Actor player)
	TakeControls(player)

	MPM_MQ_IndexReturnMarker.MoveTo(player)
	Game.ForceThirdPerson()
	player.EquipItem(DLC2ApocryphaBookWarpArmor, False, True)
	player.PlayIdle(IdleDLC2TentacleWarpBook)
	DLC2ApocryphaBookEnter.Apply()
	OBJApocryphaBookTentaclesTamriel.Play(player)
	Utility.Wait(5.0)

	DLC2ApocryphaBookEnter.PopTo(FadeToBlackHoldImod)
	player.RemoveItem(DLC2ApocryphaBookWarpArmor, 1, True)
	Bool arrived = !player.IsDead()
	If arrived
		player.MoveTo(MPM_MQ_PinnedHallMarker)
	EndIf
	FadeToBlackHoldImod.PopTo(DLC2ApocryphaBookExit)
	FadeToBlackHoldImod.Remove()

	GiveControls()
	If arrived && !MPM_MQ_Quest.GetStageDone(HallStage)
		MPM_MQ_Quest.SetStage(HallStage)
	EndIf
EndFunction


Function LeaveHall(Actor player)
	TakeControls(player)
	ActorBase playerBase = player.GetActorBase()
	playerBase.SetInvulnerable(True)

	DLC2ApocryphaRewardBookEnter.Apply()
	Utility.Wait(1.5)
	DLC2ApocryphaRewardBookEnter.PopTo(FadeToBlackHoldImod)
	player.MoveTo(MPM_MQ_IndexReturnMarker)
	FadeToBlackHoldImod.PopTo(DLC2ApocryphaRewardBookExit)
	FadeToBlackHoldImod.Remove()
	playerBase.SetInvulnerable(False)
	Utility.Wait(3.0)

	ResetHand(player, True)
	ResetHand(player, False)
	GiveControls()
EndFunction


; Dragonborn's cure for hands that keep the wrong pose after the move: an empty hand is told it is
; empty, and a staff is put back in the pack.
Function ResetHand(Actor player, Bool left)
	Int hand = 1
	String pose = "iRightHandType"
	If left
		hand = 0
		pose = "iLeftHandType"
	EndIf
	Int held = player.GetEquippedItemType(hand)
	If held == 8
		player.UnequipItem(player.GetEquippedWeapon(left), False, True)
	ElseIf held == 0
		player.SetAnimationVariableInt(pose, 0)
	EndIf
EndFunction
