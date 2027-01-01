Scriptname MPM_MQ_PlayerAliasScript extends ReferenceAlias
{The player in The Last Dusk (MPM_MQ_Quest).
A2, the whisper: after the book is read (stage 10), wait on game time for the
first night. At a quiet moment (no fight, no conversation) a Duskwing Moth comes close and the whisper
scene plays in the player's head. The scene's end sets stage 20, and stage 20
sends the moth away.
Vanilla only (no SKSE). The voice is done the way DA10 does Molag Bal's voice:
an XMarker in an alias speaks the line, through SOMDialogue2D.
A3, the dream: it comes with a sleep (RegisterForSleep, as PlayerSleepQuestScript
does). After the whisper that is the next sleep, whatever the hour. A player who goes
to bed before the moth has come hears the whisper in the sleep, and the dream
right after it, if the sleep touches the night: one sleep is always enough. When the sleep starts the screen is held black
(FadeToBlackHoldImod, as Miraak's vision does it in DLC2StandingStoneScript)
and the world's voices, sounds and music are muted, so the player never wakes into
the room: after a few seconds of dark the dream scene plays, Luna's lines, then Velenne's.
The scene's end sets stage 22, and stage 22 brings the light and the sound
back, takes the rested bonus away (the dream was no rest) and leaves a
Duskwing Moth Wing with the player.
A6, Morthal: entering Morthal after the book is read sets stage 30.
H1, Kagr-Bthar: with the lexicon (stage 85), the next change of place starts the ruin's quest.}

Scene Property MPM_MQ_DreamScene Auto
{The dream: Luna's four lines, then Velenne's one, spoken by WhisperMarker.}

ImageSpaceModifier Property FadeToBlackHoldImod Auto
ImageSpaceModifier Property FadeToBlackBackImod Auto
{The game's own fades (vanilla).}

SoundCategory Property AudioCategoryVOCGeneral Auto
{Every voice (vanilla, the Voice slider in Settings): the people around the player.}

SoundCategory Property AudioCategorySFXFadeDuringDialogue Auto
{The world's sounds (vanilla): ambience, footsteps, magic.}

SoundCategory Property AudioCategoryMUS Auto
{The music (vanilla): the inn's tunes too.}

Spell Property Rested Auto
Spell Property WellRested Auto
Spell Property MarriageRested Auto
{The game's rested bonuses (vanilla), given by PlayerSleepQuestScript on waking.}

Message Property MPM_MQ_DreamNoRestMessage Auto
{"You slept, but did not rest."}

Ingredient Property MPM_DuskwingMothWing Auto
{The wing the player wakes with (from Moth Priest - Duskwing Moth).}

Scene Property MPM_MQ_WhisperScene Auto
{The whisper: one line in Luna's voice.}

ReferenceAlias Property WhisperMarker Auto
{The quest's XMarker that speaks the line. It is moved to the player first.}

Activator Property MPM_CritterMothDuskwing Auto
{The moth the player sees (from Moth Priest - Duskwing Moths).}

GlobalVariable Property GameHour Auto
{The game's clock (vanilla global).}

Float Property NightStarts = 20.0 Auto
{The hour the night begins.}

Float Property NightEnds = 5.0 Auto
{The hour the night ends.}

Float Property DarkBeforeDream = 3.0 Auto
{Seconds of dark silence after waking, before the dream's first line.}

Float Property DarkAfterWhisper = 2.0 AutoReadOnly
{Seconds between the whisper and the dream, when both come in one sleep.}

Float Property RetryHours = 0.25 Auto
{Game hours to wait when the player is busy (fighting, talking, or controls taken).}

Quest Property MPM_MQ_TalkCheck Auto
{A small quest whose one alias (Talker) finds whoever is talking with the player.}

LocationAlias Property MorthalLoc Auto
{The quest's alias for MorthalLocation.}

ObjectReference moth
; The dream has begun and hasn't ended yet.
Bool bDreaming = False
; The player is in a sleep that brings the dream. The moth doesn't come then: the whisper is part of the sleep.
Bool bDreamSleep = False
; That sleep is over and the player lies in the dark: the whisper and the dream are on their way.
Bool bInTheDark = False


; Stage 10 calls this.
Function StartNightWait()
	Float hour = GameHour.GetValue()
	If hour >= NightStarts || hour < NightEnds
		; Already night: let an hour pass first.
		RegisterForSingleUpdateGameTime(1.0)
	Else
		RegisterForSingleUpdateGameTime(NightStarts - hour)
	EndIf
	StartDreamWait()
	CheckMorthal(GetActorReference().GetCurrentLocation())
EndFunction


Event OnUpdateGameTime()
	; Game time also passes in the Wait and Sleep menus, and a scene doesn't start there. Wait stands still
	; while a menu is open, so this goes on once it is closed.
	Utility.Wait(0.5)
	Quest q = GetOwningQuest()
	If q.GetStageDone(20) || q.GetStageDone(30)
		Return
	EndIf
	If bDreamSleep || MPM_MQ_WhisperScene.IsPlaying()
		RegisterForSingleUpdateGameTime(RetryHours)
		Return
	EndIf

	Float hour = GameHour.GetValue()
	If hour < NightStarts && hour >= NightEnds
		; Not night (the player slept or waited past it): wait for the next one.
		RegisterForSingleUpdateGameTime(NightStarts - hour)
		Return
	EndIf

	Actor player = GetActorReference()
	If player.IsInCombat() || !Game.IsMovementControlsEnabled() || !Game.IsFightingControlsEnabled() || PlayerIsTalking()
		RegisterForSingleUpdateGameTime(RetryHours)
		Return
	EndIf

	ShowMoth(player)
	WhisperMarker.GetReference().MoveTo(player, 0.0, 0.0, 120.0)
	MPM_MQ_WhisperScene.Start()
	; Look once more: if it didn't play to its end (stage 20), it comes again.
	RegisterForSingleUpdateGameTime(RetryHours)
EndEvent


; Is someone talking with the player? A conversation takes no controls away, and the
; player can't be asked who they talk to, so MPM_MQ_TalkCheck's one alias looks for the
; person: anyone nearby with IsInDialogueWithPlayer (the game's own check, as the
; courier's WICourierScript uses it). Starting the quest fills the alias, then it stops.
Bool Function PlayerIsTalking()
	MPM_MQ_TalkCheck.Start()
	Bool talking = (MPM_MQ_TalkCheck.GetAlias(0) as ReferenceAlias).GetReference() != None
	MPM_MQ_TalkCheck.Stop()
	Return talking
EndFunction


; A Duskwing Moth just in front of the player's face.
Function ShowMoth(Actor player)
	If moth
		moth.Disable()
		moth.Delete()
	EndIf
	Float angle = player.GetAngleZ()
	moth = player.PlaceAtMe(MPM_CritterMothDuskwing)
	moth.MoveTo(player, 70.0 * Math.Sin(angle), 70.0 * Math.Cos(angle), 115.0)
EndFunction


; Stage 20 calls this: the moth flies up and away, then is removed.
Function MothFliesOff()
	If moth == None
		Return
	EndIf
	Float angle = Utility.RandomFloat(0.0, 360.0)
	moth.TranslateTo(moth.X + 900.0 * Math.Sin(angle), moth.Y + 900.0 * Math.Cos(angle), moth.Z + 400.0, 0.0, 0.0, angle, 180.0, 180.0)
	RegisterForSingleUpdate(8.0)
EndFunction


Event OnUpdate()
	If moth
		moth.Disable(True)
		moth.Delete()
		moth = None
	EndIf
	; The dream holds the screen dark and the controls. If its scene didn't bring stage 22, end it here.
	If bDreaming
		If DreamDone()
			bDreaming = False
		ElseIf MPM_MQ_DreamScene.IsPlaying()
			RegisterForSingleUpdate(10.0)
		Else
			bDreaming = False
			GetOwningQuest().SetStage(22)
		EndIf
	EndIf
EndEvent

; Stages 10 and 20 call this: from now on a sleep can bring the dream.
Function StartDreamWait()
	UnregisterForSleep()
	RegisterForSleep()
EndFunction


; Stage 20 asks this: in the sleep the objective "Sleep" would come too late.
Bool Function IsDreamSleep()
	Return bDreamSleep
EndFunction


; Does a sleep between these two times (in game days) touch the night? Moths fly at night.
Bool Function TouchesNight(Float afStart, Float afEnd)
	Float startHour = (afStart - Math.Floor(afStart)) * 24.0
	Return startHour < NightEnds || startHour + (afEnd - afStart) * 24.0 > NightStarts
EndFunction


Bool Function DreamDone()
	Quest q = GetOwningQuest()
	Return q.GetStageDone(22) || q.GetStageDone(30)
EndFunction


; The screen is already dark while the player sleeps: keep it dark and quiet.
Event OnSleepStart(Float afSleepStartTime, Float afDesiredSleepEndTime)
	If DreamDone()
		UnregisterForSleep()
		Return
	EndIf
	If !GetOwningQuest().GetStageDone(20) && !TouchesNight(afSleepStartTime, afDesiredSleepEndTime)
		; A nap by day, before the moth has come: an ordinary sleep.
		bDreamSleep = False
		Return
	EndIf
	bDreamSleep = True
	RestedNotice(False)
	FadeToBlackHoldImod.Apply()
	Silence(True)
EndEvent


Event OnSleepStop(Bool abInterrupted)
	If DreamDone()
		UnregisterForSleep()
		Return
	EndIf
	If !bDreamSleep
		Return
	EndIf
	If abInterrupted
		; Woken early (an attack): no dream, wait for a whole sleep.
		bDreamSleep = False
		RestedNotice(True)
		FadeToBlackHoldImod.Remove()
		Silence(False)
		If GetOwningQuest().GetStageDone(20)
			; The whisper ended just as the sleep began: the objective was held back for a dream that didn't come.
			GetOwningQuest().SetObjectiveDisplayed(20)
		EndIf
		Return
	EndIf
	UnregisterForSleep()
	bInTheDark = True

	Game.DisablePlayerControls()
	; The player wakes into the dark and the quiet, unable to move, and then the whispers come.
	Utility.Wait(DarkBeforeDream)
	WhisperMarker.GetReference().MoveTo(GetActorReference(), 0.0, 0.0, 120.0)
	If !GetOwningQuest().GetStageDone(20)
		WhisperInSleep()
	EndIf
	MPM_MQ_DreamScene.Start()
	bDreaming = True
	RegisterForSingleUpdate(20.0)
EndEvent


; The whisper the moth would have brought, in the dark before the dream. Its end sets stage 20, as always.
Function WhisperInSleep()
	If !MPM_MQ_WhisperScene.IsPlaying()
		MPM_MQ_WhisperScene.Start()
	EndIf
	Int tries = 0
	While !GetOwningQuest().GetStageDone(20) && tries < 40
		Utility.Wait(0.5)
		tries += 1
	EndWhile
	If !GetOwningQuest().GetStageDone(20)
		; It didn't play to its end. The dream comes all the same.
		MPM_MQ_WhisperScene.Stop()
		GetOwningQuest().SetStage(20)
	EndIf
	Utility.Wait(DarkAfterWhisper)
EndFunction


; The game's own "You feel rested" comes from PlayerSleepQuestScript (Skyrim.esm), as the sleep ends, so it would
; show before the dream. For this one sleep its quest doesn't hear that the player sleeps; afterwards it does again.
; Found by its form ID, not by a property: a save keeps the properties this script had when the quest began.
Function RestedNotice(Bool on)
	Quest sleepQuest = Game.GetFormFromFile(0x000FC1A2, "Skyrim.esm") as Quest
	If !sleepQuest
		Return
	EndIf
	If on
		sleepQuest.RegisterForSleep()
	Else
		sleepQuest.UnregisterForSleep()
	EndIf
EndFunction


Function Silence(Bool quiet)
	If quiet
		AudioCategoryVOCGeneral.Mute()
		AudioCategorySFXFadeDuringDialogue.Mute()
		AudioCategoryMUS.Mute()
	Else
		AudioCategoryVOCGeneral.UnMute()
		AudioCategorySFXFadeDuringDialogue.UnMute()
		AudioCategoryMUS.UnMute()
	EndIf
EndFunction


; A6: reaching Morthal (the town, or any place inside it) after reading the book
; sets stage 30, which ends Part A. Checked as BYOHHouseBuildingScript checks its
; lumber mill: the location itself, or IsChild of it.
Event OnLocationChange(Location akOldLoc, Location akNewLoc)
	CheckMorthal(akNewLoc)
	StartKagrBthar()
EndEvent


; Also called at stage 10 (from StartNightWait), for a book read in Morthal itself.
Function CheckMorthal(Location here)
	Quest q = GetOwningQuest()
	If !here || !q.GetStageDone(10) || q.GetStageDone(30)
		Return
	EndIf
	Location morthal = MorthalLoc.GetLocation()
	If here == morthal || morthal.IsChild(here)
		q.SetStage(30)
	EndIf
EndFunction


; A game loaded in the middle of a dream must not stay silent, nor dark: the save the game makes as the player goes
; to sleep may hold the black screen.
Event OnPlayerLoadGame()
	If !MPM_MQ_DreamScene.IsPlaying() && !bDreaming && !bInTheDark
		Silence(False)
		If bDreamSleep
			RestedNotice(True)
		EndIf
		; Only while the dream is still to come: other scenes and mods use the same fade.
		If GetOwningQuest().GetStageDone(10) && !DreamDone()
			FadeToBlackHoldImod.Remove()
			bDreamSleep = False
			; Also for a save from before a sleep could bring the whisper (stage 10 didn't listen for it then).
			StartDreamWait()
		EndIf
	EndIf
	StartKagrBthar()
EndEvent


; H1: the ruin's quest (MPM_MQ_KagrBthar) runs once the player has the lexicon, also in a save that was
; past stage 85 before the ruin existed. Found by its form ID, not by a property, because a save keeps the
; properties this script had when the quest began.
Function StartKagrBthar()
	If !GetOwningQuest().GetStageDone(85)
		Return
	EndIf
	Quest ruin = Game.GetFormFromFile(0x00000319, "Moth Priest - The Last Dusk.esp") as Quest
	If ruin && !ruin.IsRunning() && !ruin.IsCompleted() && ruin.Start()
		(ruin as MPM_MQ_KagrBtharScript).Begin()
	EndIf
EndFunction


; Stage 22 calls this: the light and the sound come back, and a wing lies with the player.
Function WakeFromDream()
	bDreamSleep = False
	bInTheDark = False
	RestedNotice(True)
	FadeToBlackHoldImod.PopTo(FadeToBlackBackImod)
	FadeToBlackHoldImod.Remove()
	Silence(False)
	Game.EnablePlayerControls()
	; The dream was no rest: take the game's rested bonus away again, the way
	; PlayerSleepQuestScript does for a werewolf (RemoveRested, BeastBloodMessage).
	Actor player = GetActorReference()
	player.RemoveSpell(Rested)
	player.RemoveSpell(WellRested)
	player.RemoveSpell(MarriageRested)
	MPM_MQ_DreamNoRestMessage.Show()
	player.AddItem(MPM_DuskwingMothWing, 1)
EndFunction
