Scriptname MPM_MQ_LunaNightScript extends ReferenceAlias
{Luna on the night after the fight (The Last Dusk, piece C8, stage 58).
Stage 55 (the writ read) starts the wait, and MPM_MQ_LunaNightComingScript has it look again when the
player comes into the house. Before dark, Solvig and Luna ask the player to stay. At full dark (20:00), once the player is in the house with
Luna and Solvig, a Duskwing Moth comes in from the dark behind Luna and flies to her face, and the scene
MPM_MQ_NightScene plays: Jodanya's whisper, spoken by the quest's WhisperMarker at Luna's head with
Jodanya's voice (as Velenne speaks in B5), then Luna and Solvig. The whisper's end sends the moth
back out; the scene's end sets stage 58.
A script of its own next to MPM_MQ_LunaAliasScript and MPM_MQ_LunaWingDustScript, so those stay as
test saves know them. Waiting on game time is done as B5 does it. Vanilla only (no SKSE).}

Scene Property MPM_MQ_NightScene Auto
{The whisper, then Luna's and Solvig's lines. Its end sets stage 58.}

ReferenceAlias Property WhisperMarker Auto
{The quest's XMarker that speaks Jodanya's line. It is moved to Luna's head first.}

ReferenceAlias Property Solvig Auto
{Solvig, in her bed.}

Activator Property MPM_CritterMothDuskwing Auto
{The moth (from Moth Priest - Duskwing Moth).}

GlobalVariable Property GameHour Auto
{The game's clock (vanilla global).}

Int Property StartStage = 55 Auto
{The stage that starts the wait: the writ read.}

Int Property DoneStage = 58 Auto
{The stage the scene's end sets.}

Float Property DarkStarts = 20.0 Auto
{The hour the night's scene may start.}

Float Property DarkEnds = 5.0 Auto
{The hour the night ends.}

Float Property RetryHours = 0.25 Auto
{Game hours to wait when the player isn't in the house.}

Float Property MothSpeed = 120.0 Auto
{How fast the moth flies from the window to Luna (units a second).}

Float Property MothFrom = 300.0 Auto
{How far behind Luna the moth appears (it flies in from there, at head height).}

Float Property MothFlight = 3.0 Auto
{Seconds between the moth coming in and the whisper.}

Float Property BusyWait = 5.0 Auto
{Seconds to wait when the player is in the house, but someone is busy.}

ObjectReference moth
Bool starting = False
; the moth is on its way and the scene hasn't begun yet
Float fromX
Float fromY
Float fromZ


; Stage 55 calls this, when the writ is read, and MPM_MQ_LunaNightComingScript when the player comes in.
Function StartNightWait()
	RegisterForSingleUpdate(3.0)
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
	If !q.GetStageDone(StartStage) || q.GetStageDone(DoneStage) || MPM_MQ_NightScene.IsPlaying()
		Return
	EndIf
	If Utility.IsInMenuMode()
		; Game time also passes in the Wait and Sleep menus, and a scene doesn't start there.
		; A real-time update only counts once the menu is closed: try again then.
		RegisterForSingleUpdate(2.0)
		Return
	EndIf
	If starting
		Return
	EndIf

	Actor luna = GetActorReference()
	Actor mother = Solvig.GetActorReference()
	Bool dark = IsDark()
	If !dark
		RegisterForSingleUpdateGameTime(DarkStarts - GameHour.GetValue())
	EndIf
	If !luna || !mother || !InHouse(luna, mother)
		; The scene waits for the player to come into the house.
		If dark
			RegisterForSingleUpdateGameTime(RetryHours)
		EndIf
		Return
	EndIf
	If Busy(luna, mother)
		RegisterForSingleUpdate(BusyWait)
		Return
	EndIf

	MPM_MQ_LunaNightComingScript coming = (Self as ReferenceAlias) as MPM_MQ_LunaNightComingScript
	If !dark
		coming.AskToStay()
		Return
	EndIf

	starting = True
	coming.StopAsking()
	MothToLuna(luna)
	; Let the moth reach her before the whisper.
	Utility.Wait(MothFlight)
	WhisperMarker.GetReference().MoveTo(luna, 0.0, 0.0, 110.0)
	MPM_MQ_NightScene.Start()
	starting = False
EndFunction


; The player, Luna and Solvig are all in the house.
Bool Function InHouse(Actor luna, Actor mother)
	Cell here = Game.GetPlayer().GetParentCell()
	Return here && here.IsInterior() && luna.GetParentCell() == here && mother.GetParentCell() == here
EndFunction


Bool Function Busy(Actor luna, Actor mother)
	Return Game.GetPlayer().IsInCombat() || luna.IsInCombat() || mother.IsBleedingOut() || luna.IsInDialogueWithPlayer() || mother.IsInDialogueWithPlayer()
EndFunction


; The moth comes in from behind Luna and flies to her face.
Function MothToLuna(Actor luna)
	Float angle = luna.GetAngleZ() + 180.0
	fromX = luna.X + MothFrom * Math.Sin(angle)
	fromY = luna.Y + MothFrom * Math.Cos(angle)
	fromZ = luna.Z + 150.0
	moth = luna.PlaceAtMe(MPM_CritterMothDuskwing)
	moth.SetPosition(fromX, fromY, fromZ)
	moth.TranslateTo(luna.X, luna.Y, luna.Z + 120.0, 0.0, 0.0, luna.GetAngleZ(), MothSpeed, 90.0)
EndFunction


; The whisper's end calls this: the moth flies back the way it came, and is removed.
Function MothFliesOff()
	If !moth
		Return
	EndIf
	moth.TranslateTo(fromX, fromY, fromZ + 100.0, 0.0, 0.0, 0.0, MothSpeed, 90.0)
	RegisterForSingleUpdate(8.0)
	GotoState("MothLeaving")
EndFunction


State MothLeaving
	Event OnUpdate()
		If moth
			moth.Disable(True)
			moth.Delete()
		EndIf
		moth = None
		GotoState("")
	EndEvent
EndState
