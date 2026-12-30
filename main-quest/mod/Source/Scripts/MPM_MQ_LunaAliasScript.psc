Scriptname MPM_MQ_LunaAliasScript extends ReferenceAlias
{Luna in The Last Dusk (MPM_MQ_Quest).
B5, the moths and Velenne's voice: after the talk at the mill (stage 32), wait for
full dark (20:00). When the player is near Luna at the mill, Duskwing Moths settle
on her and the scene MPM_MQ_DuskScene plays: Velenne's lines, spoken by the quest's
WhisperMarker at Luna's head with Velenne's voice (the way DA10 gives Molag Bal a
voice), then Luna's own. Velenne's last line sends the moths away; the scene's end
sets stage 35.
Vanilla only (no SKSE). Waiting on game time is done as the whisper (A2) does it.}

Scene Property MPM_MQ_DuskScene Auto
{Velenne's four lines through Luna, then Luna's three.}

ReferenceAlias Property WhisperMarker Auto
{The quest's XMarker that speaks Velenne's lines. It is moved to Luna's head first.}

ReferenceAlias Property MillMarker Auto
{The marker by the lumber mill where Luna sits in the evening.}

Activator Property MPM_CritterMothDuskwing Auto
{The moths (from Moth Priest - Duskwing Moth).}

GlobalVariable Property GameHour Auto
{The game's clock (vanilla global).}

Quest Property DLC1VQ03Hunter Auto
Quest Property DLC1VQ03Vampire Auto
{"Prophet", on the Dawnguard side and on the vampires' side: once it is done,
Dexion Evicus is free, and Luna sends the player to him instead of Aurelian Sevo.}

ReferenceAlias Property MothPriest Auto
{The Moth Priest the player is sent to at stage 35. Objectives 35 and 36 point at it.}

ReferenceAlias Property Dexion Auto
{Dexion Evicus (Dawnguard's DLC1Dexion), once Prophet is done.}

ReferenceAlias Property Aurelian Auto
{Aurelian Sevo at his camp by the Ancestor Glade, before Prophet.}

Float Property DarkStarts = 20.0 Auto
{The hour the Duskwing Moths fly.}

Float Property DarkEnds = 5.0 Auto
{The hour the night ends.}

Float Property PlayerNear = 1000.0 Auto
{How close the player must be to Luna for the moths to come.}

Float Property AtTheMill = 1000.0 Auto
{How close Luna must be to the mill marker.}

Float Property RetryHours = 0.25 Auto
{Game hours to wait when the player is away or busy.}

Int Property MothCount = 10 Auto
{How many moths cover her.}

ObjectReference[] moths


; Stage 32 calls this, at the end of the talk at the mill.
Function StartDarkWait()
	If IsDark()
		; Already dark: the moths come right after the talk.
		RegisterForSingleUpdate(3.0)
	Else
		RegisterForSingleUpdateGameTime(DarkStarts - GameHour.GetValue())
	EndIf
EndFunction


Bool Function IsDark()
	Float hour = GameHour.GetValue()
	Return hour >= DarkStarts || hour < DarkEnds
EndFunction


Event OnUpdate()
	TryStart()
EndEvent


Event OnUpdateGameTime()
	TryStart()
EndEvent


Function TryStart()
	Quest q = GetOwningQuest()
	If !q.GetStageDone(32) || q.GetStageDone(35)
		Return
	EndIf
	If MPM_MQ_DuskScene.IsPlaying()
		; A fight can end it before its last line, which sets 35. So look again until that is done.
		RegisterForSingleUpdateGameTime(RetryHours)
		Return
	EndIf
	If Utility.IsInMenuMode()
		; Game time also passes in the Wait and Sleep menus, and a scene doesn't start there.
		; A real-time update only counts once the menu is closed: try again then.
		RegisterForSingleUpdate(2.0)
		Return
	EndIf
	If !IsDark()
		; Day came (the player waited or slept past the night): wait for the next dark.
		GetActorReference().ClearLookAt()
		If moths && GetState() == ""
			ClearMoths()
		EndIf
		RegisterForSingleUpdateGameTime(DarkStarts - GameHour.GetValue())
		Return
	EndIf

	Actor luna = GetActorReference()
	Actor player = Game.GetPlayer()
	If luna.GetDistance(player) > PlayerNear || luna.GetDistance(MillMarker.GetReference()) > AtTheMill || player.IsInCombat() || luna.IsInCombat()
		; The scene waits for the player to come back to her at the mill.
		luna.ClearLookAt()
		RegisterForSingleUpdateGameTime(RetryHours)
		Return
	EndIf

	CoverWithMoths(luna)
	WhisperMarker.GetReference().MoveTo(luna, 0.0, 0.0, 110.0)
	; She turns to the player and stays so while Velenne speaks (MothsFlyOff ends it, or the next look if the scene broke off).
	luna.SetLookAt(player, True)
	MPM_MQ_DuskScene.Start()
	RegisterForSingleUpdateGameTime(RetryHours)
EndFunction


; Duskwing Moths all around her, from her knees to her hair.
Function CoverWithMoths(Actor luna)
	If moths
		; A scene that broke off and starts again: its moths may still be on their way.
		If GetState() == "MothsLeaving"
			UnregisterForUpdate()
			GotoState("")
		EndIf
		ClearMoths()
	EndIf
	moths = new ObjectReference[10]
	Int i = 0
	While i < MothCount && i < moths.Length
		Float angle = i * 360.0 / MothCount
		Float distance = Utility.RandomFloat(20.0, 40.0)
		ObjectReference moth = luna.PlaceAtMe(MPM_CritterMothDuskwing)
		moth.MoveTo(luna, distance * Math.Sin(angle), distance * Math.Cos(angle), Utility.RandomFloat(40.0, 130.0))
		moths[i] = moth
		i += 1
	EndWhile
EndFunction


; Velenne's last line calls this: the moths lift and scatter, then are removed.
Function MothsFlyOff()
	GetActorReference().ClearLookAt()
	If !moths
		Return
	EndIf
	Int i = 0
	While i < moths.Length
		ObjectReference moth = moths[i]
		If moth
			Float angle = Utility.RandomFloat(0.0, 360.0)
			moth.TranslateTo(moth.X + 900.0 * Math.Sin(angle), moth.Y + 900.0 * Math.Cos(angle), moth.Z + Utility.RandomFloat(300.0, 600.0), 0.0, 0.0, angle, Utility.RandomFloat(150.0, 250.0), 180.0)
		EndIf
		i += 1
	EndWhile
	RegisterForSingleUpdate(8.0)
	GotoState("MothsLeaving")
EndFunction


Function ClearMoths()
	Int i = 0
	While i < moths.Length
		If moths[i]
			moths[i].Disable(True)
			moths[i].Delete()
			moths[i] = None
		EndIf
		i += 1
	EndWhile
EndFunction


State MothsLeaving
	Event OnUpdate()
		ClearMoths()
		GotoState("")
	EndEvent
EndState


; Prophet is done: Dexion Evicus is free (the Dawnguard side or the vampires' side).
Bool Function DexionIsFree()
	Return (DLC1VQ03Hunter && DLC1VQ03Hunter.IsCompleted()) || (DLC1VQ03Vampire && DLC1VQ03Vampire.IsCompleted())
EndFunction


; Stage 35 calls this: the objective names Dexion, or Aurelian Sevo before Prophet.
; The MothPriest alias is filled first, so the objective's marker points at him.
Function ShowNextObjective()
	Quest q = GetOwningQuest()
	; It is dark now and the supper waits (stage 37): the player is a guest in Solvig's house from here on, not a
	; trespasser. Her house's faction is found by its form ID, because a save keeps the properties of this script.
	Game.GetPlayer().AddToFaction(Game.GetFormFromFile(0x00000018, "Moth Priest - Main Quest.esp") as Faction)
	; Solvig sleeps from 22:00: no supper from her bed.
	(q.GetAlias(7) as MPM_MQ_SolvigAsleepScript).Guard()
	If q.IsObjectiveDisplayed(32)
		q.SetObjectiveCompleted(32)
	EndIf
	If DexionIsFree()
		MothPriest.ForceRefTo(Dexion.GetReference())
		q.SetObjectiveDisplayed(35)
	Else
		MothPriest.ForceRefTo(Aurelian.GetReference())
		q.SetObjectiveDisplayed(36)
	EndIf
	; Luna's letter for him waits at the supper.
	If !q.GetStageDone(37)
		q.SetObjectiveDisplayed(37)
	EndIf
EndFunction
