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
Packages keep both inside until 50, and standing still for the two scenes. Vanilla only (no SKSE).}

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
		EndIf
		Return
	EndIf
	BringJodanya()
	If Ready(Luna.GetActorReference()) && Ready(Jodanya.GetActorReference()) && !Utility.IsInMenuMode() && !Game.GetPlayer().IsInCombat()
		bStarted = True
		; Before the scene: a voice that is far away gets no subtitle.
		VoiceMarker.GetReference().MoveTo(Luna.GetActorReference(), 0.0, 0.0, 110.0)
		what.Start()
	Else
		Nudge()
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
		keeper.MoveTo(MPM_MQ_JodanyaBed)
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
			If !Here(foe)
				; It followed the player out of the door.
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
