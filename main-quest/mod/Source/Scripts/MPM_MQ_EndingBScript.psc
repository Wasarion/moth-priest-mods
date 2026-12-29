Scriptname MPM_MQ_EndingBScript extends Quest
{Ending B, the Scroll to Solitude (The Last Dusk, piece I4, stages 115 to 125), on the quest MPM_MQ_EndingB.
One look every two seconds drives it all; this quest's own stages say how far it is:
10  the player has handed the Scroll over (Begin)
15  Jodanya has already said her line, in the talk itself
20  the two lines about it are said (MPM_MQ_HandOverScene). Now it waits for the night, or, if the eye was
    ever turned, not at all
30  the attack: three waves out of the books, while the player is in the library
40  the last of them is dead
50  the farewell is over (MPM_MQ_FarewellScene): the rewards, the end of the quest
Luna and Jodanya can't die (essential in the Main Quest's aliases). They throw Wing Dust in turn.
Packages keep both inside until 50, and standing still for the two scenes.
A fight in a small room can throw somebody through the floor or onto a shelf, and there they never get up.
Then the farewell would never come. So if one of them is still down, or stands where no floor is, a while
after the fight, the screen goes dark for a moment and both stand in the library again (PutRight). The same
happens when the farewell can't begin for half a minute for any other reason.
Vanilla only (no SKSE).}

Quest Property MPM_MQ_Quest Auto
{The Main Quest.}

MPM_MQ_ChoiceScript Property MPM_MQ_KagrBthar Auto
{Takes the Scroll and the casing.}

Quest Property MPM_MQ_After Auto
{The cleaning up after every ending (I5). May stay empty until I5 is built.}

GlobalVariable Property MPM_MQ_EyeTurned_Bool Auto
{1 if the player ever turned the dial with the eye (H6).}

GlobalVariable Property GameHour Auto

ReferenceAlias Property Luna Auto
ReferenceAlias Property Jodanya Auto
ReferenceAlias Property VoiceMarker Auto
{The Main Quest's WhisperMarker: speaks Velenne's lines at Luna's head.}

ReferenceAlias Property MainLuna Auto
{The alias Luna of the Main Quest: MPM_MQ_LunaAliasScript there makes the moths.}

Scene Property MPM_MQ_HandOverScene Auto
Scene Property MPM_MQ_FarewellScene Auto

Cell Property MPM_MQ_LibraryCell Auto

ObjectReference Property MPM_MQ_JodanyaBed Auto
{Where Jodanya is put if she is outside at her door.}

ObjectReference Property MPM_MQ_OpenBooks Auto
{The parent of all the open books. Initially disabled.}

ObjectReference[] Property BookMarkers Auto
{Where they come out: at least three, by the shelves, on free floor.}

ActorBase Property Seeker Auto
ActorBase Property Lurker Auto
{The game's own, that grow with the player.}

SPELL Property MPM_MQ_WingDustApocrypha Auto
{Wing Dust that also works on these.}

ImageSpaceModifier Property DLC2ApocryphaBookEnter Auto
Sound Property OBJApocryphaBookTentaclesTamriel Auto
{The game's Black Books: the screen and the sound.}

ImageSpaceModifier Property FadeToBlackImod Auto
ImageSpaceModifier Property FadeToBlackHoldImod Auto
ImageSpaceModifier Property FadeToBlackBackImod Auto
{The game's own, for PutRight.}

SPELL Property MPM_MQ_MothSight Auto
{Luna teaches it.}

ObjectReference Property MPM_MQ_LibraryGuestBedRef Auto
{A bed for the player. Initially disabled.}

Float Property NightStart = 20.0 Auto
Float Property NightEnd = 5.0 Auto
Float Property Near = 1000.0 Auto
Float Property DustDistance = 1200.0 Auto

; The scene that should be playing has been started.
Bool bStarted = False
; 0 before the first wave, then 1 to 3.
Int iWave = 0
Actor[] foes
; Looks at the farewell in which one of the two couldn't come.
Int iStuck = 0
; Looks at a farewell that could have begun, but for Luna or Jodanya.
Int iWaits = 0
; Looks since the last Wing Dust, and whose turn it is.
Int iLooks = 0
Bool bLunasTurn = True


; The end of the player's talk calls this, right after Start(). True if Jodanya has said her line in it.
Function Begin(Bool jodanyaSpoke)
	If GetStageDone(10) || MPM_MQ_KagrBthar.EndingBegun()
		Return
	EndIf
	If jodanyaSpoke
		SetStage(15)
	EndIf
	SetStage(10)
	MPM_MQ_KagrBthar.HandOver(True)
	MPM_MQ_Quest.SetStage(115)
	Nudge()
	RegisterForSingleUpdate(2.0)
EndFunction


Event OnUpdate()
	If !GetStageDone(10) || GetStageDone(50)
		Return
	EndIf
	If !GetStageDone(20)
		LookScene(MPM_MQ_HandOverScene)
	ElseIf !GetStageDone(30)
		LookNight()
	ElseIf !GetStageDone(40)
		LookFight()
	Else
		LookScene(MPM_MQ_FarewellScene)
	EndIf
	RegisterForSingleUpdate(2.0)
EndEvent


Function Nudge()
	Luna.TryToEvaluatePackage()
	Jodanya.TryToEvaluatePackage()
EndFunction


; ---- the two scenes

; Starts the scene once everyone is ready, and again if it broke off.
Function LookScene(Scene what)
	If what.IsPlaying()
		Return
	EndIf
	If bStarted
		bStarted = False
		If what == MPM_MQ_FarewellScene
			VelenneGoes()
			; It broke off, or never got going: three times is enough.
			iWaits += 5
		EndIf
		Return
	EndIf
	BringJodanya()
	If what == MPM_MQ_FarewellScene && Here(Game.GetPlayer()) && (Lost(Luna.GetActorReference()) || Lost(Jodanya.GetActorReference()))
		iStuck += 1
		GetUp(Luna.GetActorReference())
		GetUp(Jodanya.GetActorReference())
		If iStuck >= 6
			iStuck = 0
			PutRight()
		EndIf
		Return
	EndIf
	iStuck = 0
	Calm(Luna.GetActorReference(), what == MPM_MQ_FarewellScene)
	Calm(Jodanya.GetActorReference(), what == MPM_MQ_FarewellScene)
	If Ready(Luna.GetActorReference()) && Ready(Jodanya.GetActorReference()) && !Utility.IsInMenuMode() && !Game.GetPlayer().IsInCombat()
		bStarted = True
		; Before the scene: a voice that is far away gets no subtitle.
		VoiceMarker.GetReference().MoveTo(Luna.GetActorReference(), 0.0, 0.0, 110.0)
		what.Start()
	Else
		Nudge()
		If what == MPM_MQ_FarewellScene
			NotYet()
		EndIf
	EndIf
EndFunction


; The fight is over and the player is here, but one of the two isn't ready: sitting, too far away, whatever it
; is. After half a minute (15 looks) they are put right, so that the quest always comes to its end.
Function NotYet()
	Actor player = Game.GetPlayer()
	If !Here(player) || player.IsInCombat() || Utility.IsInMenuMode()
		Return
	EndIf
	If Luna.GetActorReference().IsInDialogueWithPlayer() || Jodanya.GetActorReference().IsInDialogueWithPlayer()
		Return
	EndIf
	iWaits += 1
	If iWaits >= 15
		iWaits = 0
		PutRight()
	EndIf
EndFunction


; Down, or standing where no floor is. The hall's floor is 0 high, its gallery 288, and nothing is below. The
; stair to the gallery is in the east (X over 1680), the way in with its three stairs in the south (Y under -360).
Bool Function Lost(Actor who)
	Return who.IsBleedingOut() || OffTheFloor(who)
EndFunction


Bool Function OffTheFloor(Actor who)
	If who.Z < -30.0
		Return True
	EndIf
	; Between the floors: on a stair, or on top of a shelf or a table.
	Return who.Z > 40.0 && who.Z < 250.0 && who.X < 1680.0 && who.Y > -360.0
EndFunction


; In the dark, so nobody sees it: both on their feet on the lower floor.
Function PutRight()
	FadeToBlackImod.Apply()
	Utility.Wait(1.5)
	FadeToBlackImod.PopTo(FadeToBlackHoldImod)
	StandUp(Luna.GetActorReference(), 1)
	StandUp(Jodanya.GetActorReference(), 0)
	Utility.Wait(1.5)
	Nudge()
	FadeToBlackHoldImod.PopTo(FadeToBlackBackImod)
	FadeToBlackHoldImod.Remove()
EndFunction


Function StandUp(Actor who, Int place)
	who.StopCombat()
	; Off and on again: this ends a fall that never came to its end.
	who.Disable()
	who.MoveTo(BookMarkers[place])
	who.Enable()
	GetUp(who)
EndFunction


; Hit by accident, one of them may still be angry with the player; or, once every foe is dead (any), with the
; other one. In that small room their fight went on for as long as half a minute, and the farewell waited.
Function Calm(Actor who, Bool any)
	If who.IsInCombat() && (any || who.GetCombatTarget() == Game.GetPlayer())
		who.StopCombat()
		who.StopCombatAlarm()
	EndIf
EndFunction


; Somebody essential who is down stays down, even with full health, until their health changes once more
; (seen in the game). So a scratch, and its healing.
Function GetUp(Actor who)
	If who.IsBleedingOut()
		who.DamageActorValue("Health", 1.0)
		who.RestoreActorValue("Health", 1000.0)
	EndIf
EndFunction


; In the library, near the player, on their feet, awake and free. Someone who sits doesn't begin a line.
Bool Function Ready(Actor who)
	Actor player = Game.GetPlayer()
	If !Here(who) || !Here(player) || who.GetDistance(player) > Near
		Return False
	EndIf
	Return who.GetSitState() == 0 && who.GetSleepState() == 0 && !who.IsBleedingOut() && !who.IsInCombat() && !who.IsInDialogueWithPlayer()
EndFunction


Bool Function Here(Actor who)
	Return who != None && who.GetParentCell() == MPM_MQ_LibraryCell
EndFunction


; In the evening she stands at her door outside. While the player is inside, nobody sees her come in.
Function BringJodanya()
	Actor keeper = Jodanya.GetActorReference()
	If !Here(keeper) && Here(Game.GetPlayer())
		; A marker on the open floor of the upper level, found by form ID, because a save keeps the properties this
		; script had when the quest began. On the bed itself she would stand on top of it.
		ObjectReference spot = Game.GetFormFromFile(0x00000D82, "Moth Priest - Main Quest.esp") as ObjectReference
		If !spot
			spot = MPM_MQ_JodanyaBed
		EndIf
		keeper.MoveTo(spot)
	EndIf
EndFunction


; The end of MPM_MQ_HandOverScene calls this.
Function LinesSaid()
	bStarted = False
	SetStage(20)
EndFunction


; ---- the night

Function LookNight()
	Float hour = GameHour.GetValue()
	If MPM_MQ_EyeTurned_Bool.GetValue() == 0.0 && hour < NightStart && hour >= NightEnd
		Return
	EndIf
	Actor player = Game.GetPlayer()
	If !Here(player) || Utility.IsInMenuMode() || player.IsInCombat() || player.GetSleepState() != 0
		Return
	EndIf
	If player.GetPositionY() < -360.0
		; Still on the way down: they come once the player is in the hall.
		Return
	EndIf
	BringJodanya()
	Actor girl = Luna.GetActorReference()
	Actor keeper = Jodanya.GetActorReference()
	If !Here(girl) || !Here(keeper) || girl.IsInDialogueWithPlayer() || keeper.IsInDialogueWithPlayer()
		Return
	EndIf
	SetStage(30)
	MPM_MQ_Quest.SetStage(120)
	MPM_MQ_OpenBooks.Enable()
	DLC2ApocryphaBookEnter.Apply()
	OBJApocryphaBookTentaclesTamriel.Play(player)
	Utility.Wait(3.0)
	DLC2ApocryphaBookEnter.Remove()
	NextWave()
EndFunction


; ---- the fight

; Two Seekers; three Seekers; a Lurker with two Seekers. If the eye was turned, the Lurker comes first.
Function NextWave()
	iWave += 1
	Int kind = iWave
	If MPM_MQ_EyeTurned_Bool.GetValue() != 0.0
		kind -= 1
		If kind == 0
			kind = 3
		EndIf
	EndIf
	foes = New Actor[3]
	foes[0] = ComeOut(Seeker, 0)
	foes[1] = ComeOut(Seeker, 1)
	If kind == 2
		foes[2] = ComeOut(Seeker, 2)
	ElseIf kind == 3
		foes[2] = ComeOut(Lurker, 2)
	EndIf
	iLooks = 0
EndFunction


Actor Function ComeOut(ActorBase who, Int place)
	Actor foe = BookMarkers[place].PlaceAtMe(who, 1, False, True) as Actor
	foe.Enable(True)
	foe.StartCombat(Game.GetPlayer())
	Return foe
EndFunction


Function LookFight()
	Actor player = Game.GetPlayer()
	If !Here(player)
		; The player ran out. Nothing new comes until they are back.
		Return
	EndIf
	If !foes
		; A game loaded in the moment before the first wave.
		NextWave()
		Return
	EndIf
	Int alive = 0
	Int i = 0
	While i < foes.Length
		Actor foe = foes[i]
		If foe && !foe.IsDead() && !foe.IsDisabled()
			alive += 1
			If !Here(foe) || (iLooks == 3 && OffTheFloor(foe))
				; It followed the player out of the door, or a blow threw it where nobody can reach it.
				foe.MoveTo(BookMarkers[i])
			EndIf
			If !foe.IsInCombat()
				foe.StartCombat(player)
			EndIf
		EndIf
		i += 1
	EndWhile
	If alive == 0
		If iWave < 3
			NextWave()
		Else
			FightOver()
		EndIf
		Return
	EndIf
	iLooks += 1
	If iLooks >= 4
		iLooks = 0
		ThrowWingDust()
	EndIf
EndFunction


; Luna and Jodanya in turn, at the foe nearest to them.
Function ThrowWingDust()
	Actor who = Jodanya.GetActorReference()
	If bLunasTurn
		who = Luna.GetActorReference()
	EndIf
	bLunasTurn = !bLunasTurn
	If !Here(who) || who.IsBleedingOut()
		Return
	EndIf
	Actor target = None
	Int i = 0
	While i < foes.Length
		Actor foe = foes[i]
		If foe && !foe.IsDead() && who.GetDistance(foe) < DustDistance
			If !target || who.GetDistance(foe) < who.GetDistance(target)
				target = foe
			EndIf
		EndIf
		i += 1
	EndWhile
	If target
		MPM_MQ_WingDustApocrypha.Cast(who, target)
	EndIf
EndFunction


Function FightOver()
	MPM_MQ_Quest.SetObjectiveCompleted(120)
	Luna.GetActorReference().StopCombat()
	Jodanya.GetActorReference().StopCombat()
	GetUp(Luna.GetActorReference())
	GetUp(Jodanya.GetActorReference())
	bStarted = False
	SetStage(40)
	Nudge()
EndFunction


; ---- the farewell

; The first phase of MPM_MQ_FarewellScene calls this as it begins.
Function VelenneComes()
	(MainLuna as MPM_MQ_LunaAliasScript).CoverWithMoths(Luna.GetActorReference())
EndFunction


; The end of Velenne's last line calls this.
Function VelenneGoes()
	(MainLuna as MPM_MQ_LunaAliasScript).MothsFlyOff()
EndFunction


; The end of MPM_MQ_FarewellScene calls this.
Function FarewellOver()
	If GetStageDone(50)
		Return
	EndIf
	SetStage(50)
	MPM_MQ_OpenBooks.Disable(True)
	MPM_MQ_LibraryGuestBedRef.Enable()
	Game.GetPlayer().AddSpell(MPM_MQ_MothSight)
	MPM_MQ_Quest.SetStage(125)
	MPM_MQ_Quest.SetStage(200)
	If MPM_MQ_After
		MPM_MQ_After.Start()
	EndIf
	Nudge()
EndFunction
