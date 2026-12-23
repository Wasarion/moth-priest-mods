Scriptname MPM_MQ_ScrollQuestScript extends Quest
{The Scroll of the Last Dusk and its Dwarven casing (The Last Dusk, piece H6, stage 97), on the quest
MPM_MQ_KagrBthar, next to MPM_MQ_KagrBtharScript. A script of its own, so that one stays as saves know it.
- GiveBoth: stage 97 of the Main Quest gives the player the Scroll and the casing, as quest items (the
  aliases ScrollItem and CasingItem).
- ReadScroll: the player reads the Scroll. Built like the game's ElderScrollScript for a wrong place: the
  menus close, first person, the reading idle and its effect, then blind for a moment. The first time only,
  three lines of the vision and one perk point.
This quest's own stage 10: the Scroll has been read once. Vanilla only (no SKSE).}

ReferenceAlias Property ScrollItem Auto
{The Scroll in the player's pack. Quest Object.}

ReferenceAlias Property CasingItem Auto
{The casing in the player's pack. Quest Object.}

Book Property MPM_MQ_Scroll Auto
{The Scroll of the Last Dusk.}

Book Property MPM_MQ_CasingBook Auto
{Dwarven Casing, the thing to carry.}

MPM_MQ_CasingScript Property MPM_MQ_CasingRef Auto
{The casing on the plinth.}

Message Property MPM_MQ_VisionMessage1 Auto
{"The stars widen into holes of light."}

Message Property MPM_MQ_VisionMessage2 Auto
{"Moths rise into them by the thousand."}

Message Property MPM_MQ_VisionMessage3 Auto
{"At the very edge, an eye that does not blink."}

Armor Property ElderScrollHandAttachArmor Auto
{The open scroll in the player's hands (vanilla).}

Idle Property idleReadElderScroll Auto
{The player holds the scroll up and reads (vanilla).}

Idle Property IdleStop Auto
{Ends the reading (vanilla).}

VisualEffect Property FXReadElderScrollEffect Auto
{The signs that light up round the reader (vanilla).}

ImageSpaceModifier Property FXReadScrollsBlindImod Auto
{White, then blind (vanilla).}

Sound Property OBJElderScrollBlindIn2D Auto
{The sight goes (vanilla).}

Sound Property OBJElderScrollBlindOut2D Auto
{The sight comes back (vanilla).}

Float Property EffectSeconds = 8.1 Auto
{How long the effect plays, as in the game's script.}

Float Property LineSeconds = 2.0 Auto
{How long each line of the vision has. The blindness lasts 8 seconds, so three lines fit in it.}

Float Property BlindSeconds = 3.0 Auto
{How long a later reading takes, as in the game's script.}

Int Property ReadStage = 10 Auto
{This quest's own stage: read once.}

; The Scroll is being read. A second click in the meantime does nothing.
Bool bReading = False


; Stage 97 of the Main Quest calls this.
Function GiveBoth()
	MPM_MQ_CasingRef.Empty()
	Give(ScrollItem, MPM_MQ_Scroll)
	Give(CasingItem, MPM_MQ_CasingBook)
EndFunction


; Makes one, puts it in its alias first (so it is a quest item from the start), then in the pack.
Function Give(ReferenceAlias itemAlias, Book item)
	If itemAlias.GetReference()
		Return
	EndIf
	Actor player = Game.GetPlayer()
	ObjectReference made = player.PlaceAtMe(item)
	itemAlias.ForceRefTo(made)
	player.AddItem(made, 1)
EndFunction


; The Scroll calls this each time the player uses it.
Function ReadScroll()
	Actor player = Game.GetPlayer()
	If bReading || player.IsDead() || !Game.IsMovementControlsEnabled()
		Return
	EndIf
	bReading = True

	; Set before the point is given: whatever happens, there is never a second one.
	Bool first = !GetStageDone(ReadStage)
	If first
		SetStage(ReadStage)
	EndIf

	; Movement, fighting, camera switch, looking (kept), sneaking, menus, activating, journal. Without its
	; menus the pack closes, and Wait goes on.
	Bool drawn = player.IsWeaponDrawn()
	Game.ForceFirstPerson()
	Game.DisablePlayerControls(True, True, True, False, True, True, True, True)
	If drawn
		Utility.Wait(2.0)
	Else
		Utility.Wait(0.5)
	EndIf

	; Sitting counts riding too: then no idle, as in the game's script. From here on the same steps and
	; times as the game's ElderScrollScript.
	Bool standing = player.GetSitState() == 0
	If standing
		player.EquipItem(ElderScrollHandAttachArmor, False, True)
		player.PlayIdle(idleReadElderScroll)
		Utility.Wait(1.05)
	EndIf
	OBJElderScrollBlindIn2D.Play(player)
	Utility.Wait(0.5)
	Game.ShakeCamera(player, 0.5, 1.5)
	FXReadElderScrollEffect.Play(player, EffectSeconds)
	FXReadScrollsBlindImod.Apply()
	Utility.Wait(1.0)
	If first
		MPM_MQ_VisionMessage1.Show()
		Utility.Wait(LineSeconds)
		MPM_MQ_VisionMessage2.Show()
		Utility.Wait(LineSeconds)
		MPM_MQ_VisionMessage3.Show()
		Utility.Wait(LineSeconds)
	Else
		Utility.Wait(BlindSeconds)
	EndIf

	If standing
		player.PlayIdle(IdleStop)
	EndIf
	player.RemoveItem(ElderScrollHandAttachArmor, player.GetItemCount(ElderScrollHandAttachArmor), True)
	Game.EnablePlayerControls(True, True, True, False, True, True, True, True)
	OBJElderScrollBlindOut2D.Play(player)
	If first
		Game.AddPerkPoints(1)
	EndIf
	bReading = False
EndFunction
