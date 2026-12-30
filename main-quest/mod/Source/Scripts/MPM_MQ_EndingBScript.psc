Scriptname MPM_MQ_EndingBScript extends Quest
{Ending B, the Scroll to Solitude (The Last Dusk, piece I4, stages 115 to 125), on the quest MPM_MQ_EndingB.
One look every two seconds drives it all; this quest's own stages say how far it is:
10  the player has handed the Scroll over (Begin)
15  Jodanya has already said her line, in the talk itself
20  the two lines about it are said (MPM_MQ_HandOverScene). Now it waits for the night, or, if the eye was
    ever turned, not at all
30  the attack: three waves out of the books, with a short rest between them, while the player is in the library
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
{Where they come out. The third is the middle of the open floor: the Lurker needs the room.}

ActorBase Property Seeker Auto
ActorBase Property Lurker Auto
{The game's own. They grow with the player, but a Seeker is never below level 21 and a Lurker never below 24.}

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
Int Property StrongFrom = 30 Auto
{From this level on the first wave has two Seekers, and one comes with the Lurker.}
Int Property Rest = 4 Auto
{Looks (of two seconds) between two waves.}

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
; Looks since the last foe of a wave fell.
Int iRest = 0
; Jodanya's courage before the fight, and whether she has more of it now.
Float fCourage = 0.0
Bool bBrave = False

; Looks so far while somebody is too far away for the two lines (Fetch).
Int iFar = 0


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
		Else
			Fetch()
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


; Down, or standing where no floor is. The hall's floor is 0 high, its gallery 288, and nothing is below. Three
; ways lead up: the open stairs by the hall's north wall (X 800 to 1220, Y 870 to 1050), the stair in the east
; (X over 1680), and the way in with its three stairs in the south (Y under -360).
Bool Function Lost(Actor who)
	Return who.IsBleedingOut() || OffTheFloor(who)
EndFunction


Bool Function OffTheFloor(Actor who)
	If who.Z < -30.0
		Return True
	EndIf
	; On the open stairs (30 Dec 2026).
	If who.X > 800.0 && who.X < 1220.0 && who.Y > 870.0 && who.Y < 1050.0
		Return False
	EndIf
	; Between the floors: on top of a shelf or a table.
	Return who.Z > 40.0 && who.Z < 250.0 && who.X < 1680.0 && who.Y > -360.0
EndFunction


; In the dark, so nobody sees it: both on their feet on the lower floor.
Function PutRight()
	FadeToBlackImod.Apply()
	Utility.Wait(1.5)
	FadeToBlackImod.PopTo(FadeToBlackHoldImod)
	; The middle of the hall: near enough to the player at either end of it.
	ObjectReference spot = Game.GetFormFromFile(0x00000D82, "Moth Priest - Main Quest.esp") as ObjectReference
	If !spot
		spot = BookMarkers[0]
	EndIf
	StandUp(Luna.GetActorReference(), BookMarkers[2])
	StandUp(Jodanya.GetActorReference(), spot)
	Utility.Wait(1.5)
	Nudge()
	FadeToBlackHoldImod.PopTo(FadeToBlackBackImod)
	FadeToBlackHoldImod.Remove()
EndFunction


Function StandUp(Actor who, ObjectReference place)
	who.StopCombat()
	; Off and on again: this ends a fall that never came to its end.
	who.Disable()
	who.MoveTo(place)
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


; The Scroll is handed over, but one of the two is far away, on another floor or in the bedrooms, and doesn't
; always come (seen 30 Dec 2026: the scene then waited forever). After five looks, about ten seconds, whoever is
; still far off and out of the player's sight is put in the hall.
Function Fetch()
	If !Here(Game.GetPlayer()) || Game.GetPlayer().IsInCombat() || Utility.IsInMenuMode()
		Return
	EndIf
	iFar += 1
	If iFar < 5
		Return
	EndIf
	iFar = 0
	FetchOne(Luna.GetActorReference(), -60.0)
	FetchOne(Jodanya.GetActorReference(), 60.0)
EndFunction


Function FetchOne(Actor who, Float side)
	Actor player = Game.GetPlayer()
	If !Here(who) || who.IsInDialogueWithPlayer() || who.GetDistance(player) <= Near || player.HasLOS(who)
		Return
	EndIf
	ObjectReference hall = Game.GetFormFromFile(0x00000D82, "Moth Priest - Main Quest.esp") as ObjectReference
	; In the hall already: then the way to the player is short, and they walk it.
	If hall && who.GetDistance(hall) > 400.0
		who.MoveTo(hall, side, 0.0, 0.0, False)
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
		; A marker on the open floor of the hall, found by form ID, because a save keeps the properties this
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

; One Seeker; two Seekers; a Lurker. If the eye was turned, the Lurker comes first. A strong player
; (StrongFrom) meets two, two, and a Lurker with one Seeker. Never more than two foes at once: at half health a
; Seeker makes one to three doubles of itself, the stronger the more (the game's own script). And with three
; places, the one nearest to the player always stays empty.
Function NextWave()
	iWave += 1
	iRest = 0
	Brave(True)
	iLooks = 0
	Int kind = iWave
	If MPM_MQ_EyeTurned_Bool.GetValue() != 0.0
		kind -= 1
		If kind == 0
			kind = 3
		EndIf
	EndIf
	Int seekers = kind
	If kind == 3
		seekers = 0
	EndIf
	If kind != 2 && Game.GetPlayer().GetLevel() >= StrongFrom
		seekers += 1
	EndIf
	ObjectReference[] spots = FarthestFirst()
	foes = New Actor[3]
	Int next = 0
	If kind == 3
		; In the middle of the floor, unless the player stands there.
		ObjectReference middle = BookMarkers[2]
		If middle.GetDistance(Game.GetPlayer()) < 350.0
			middle = spots[0]
		EndIf
		foes[2] = ComeOut(Lurker, middle, Game.GetPlayer())
		If spots[0] == middle
			next = 1
		EndIf
	EndIf
	Int i = 0
	While i < seekers
		; The second one goes for Luna or Jodanya, so they aren't all on the player at once.
		Actor target = Game.GetPlayer()
		If i == 1
			target = Helper()
		EndIf
		foes[i] = ComeOut(Seeker, spots[next + i], target)
		i += 1
	EndWhile
EndFunction


; Jodanya stands her ground while the fight lasts. Without this she ran up the stairs, as Luna does.
Function Brave(Bool now)
	If now == bBrave
		Return
	EndIf
	Actor keeper = Jodanya.GetActorReference()
	If now
		fCourage = keeper.GetActorValue("Confidence")
		keeper.SetActorValue("Confidence", 4.0)
	Else
		keeper.SetActorValue("Confidence", fCourage)
	EndIf
	bBrave = now
EndFunction


; The three places, the one farthest from the player first: nobody appears at the player's back.
ObjectReference[] Function FarthestFirst()
	Actor player = Game.GetPlayer()
	ObjectReference[] spots = New ObjectReference[3]
	spots[0] = BookMarkers[0]
	spots[1] = BookMarkers[1]
	spots[2] = BookMarkers[2]
	Int pass = 0
	While pass < 2
		Int i = 0
		While i < 2
			If spots[i].GetDistance(player) < spots[i + 1].GetDistance(player)
				ObjectReference nearer = spots[i]
				spots[i] = spots[i + 1]
				spots[i + 1] = nearer
			EndIf
			i += 1
		EndWhile
		pass += 1
	EndWhile
	Return spots
EndFunction


; Jodanya or Luna, whoever is here and on their feet; else the player.
Actor Function Helper()
	Actor keeper = Jodanya.GetActorReference()
	If Here(keeper) && !keeper.IsBleedingOut()
		Return keeper
	EndIf
	Actor girl = Luna.GetActorReference()
	If Here(girl) && !girl.IsBleedingOut()
		Return girl
	EndIf
	Return Game.GetPlayer()
EndFunction


Actor Function ComeOut(ActorBase who, ObjectReference place, Actor target)
	; Not switched off first: Enable() moves somebody up to 300 units away from their place (measured 29 Dec),
	; and the Lurker got stuck in the side aisle.
	Actor foe = place.PlaceAtMe(who, 1, False, False) as Actor
	foe.StartCombat(target)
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
		If iWave >= 3
			FightOver()
		ElseIf iRest >= Rest
			NextWave()
		Else
			; A moment to drink something, and for Luna and Jodanya to get up again.
			iRest += 1
			Calm(Luna.GetActorReference(), True)
			Calm(Jodanya.GetActorReference(), True)
			GetUp(Luna.GetActorReference())
			GetUp(Jodanya.GetActorReference())
		EndIf
		Return
	EndIf
	iLooks += 1
	If iLooks >= 4
		iLooks = 0
		ThrowWingDust()
	EndIf
EndFunction


; Luna and Jodanya in turn; the other one, if the one whose turn it is can't.
Function ThrowWingDust()
	Actor first = Jodanya.GetActorReference()
	Actor second = Luna.GetActorReference()
	If bLunasTurn
		first = Luna.GetActorReference()
		second = Jodanya.GetActorReference()
	EndIf
	bLunasTurn = !bLunasTurn
	If !Throws(first)
		Throws(second)
	EndIf
EndFunction


; At the foe nearest to them. Somebody who is down gets up instead, and throws the next time.
Bool Function Throws(Actor who)
	If !Here(who)
		Return False
	EndIf
	If who.IsBleedingOut()
		GetUp(who)
		Return False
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
	If !target
		Return False
	EndIf
	MPM_MQ_WingDustApocrypha.Cast(who, target)
	Return True
EndFunction


Function FightOver()
	MPM_MQ_Quest.SetObjectiveCompleted(120)
	Brave(False)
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
