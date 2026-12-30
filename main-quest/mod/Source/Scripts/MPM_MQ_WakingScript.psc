Scriptname MPM_MQ_WakingScript extends Quest
{Back from Apocrypha (The Last Dusk, piece F6, stage 75).
Stage 73, the deal with Hermaeus Mora, starts this quest. Once the player is out of the Hall of Pinned
Moths and has had a few quiet seconds (no fight, no talk, controls on), a Duskwing Moth comes close and
Luna whispers in the player's head. The whisper's end sets stage 75, and stage 75 sends the moth away.
Then this quest stops.
The same moth and voice as the first whisper (MPM_MQ_PlayerAliasScript), but counted in seconds, not in
game hours: this one comes right after waking.
Vanilla only (no SKSE).}

Quest Property MPM_MQ_Quest Auto
{The Main Quest.}

Location Property MPM_MQ_PinnedHallLocation Auto
{The Hall's own location: the whisper waits while the player is still in there.}

Scene Property MPM_MQ_WakingScene Auto
{The whisper: one line in Luna's voice. Its end sets stage 75.}

ReferenceAlias Property WhisperMarker Auto
{The Main Quest's XMarker that speaks the line. It is moved to the player first.}

Activator Property MPM_CritterMothDuskwing Auto
{The moth the player sees (from Moth Priest - Duskwing Moths).}

Quest Property MPM_MQ_TalkCheck Auto
{A small quest whose one alias (Talker) finds whoever is talking with the player.}

ReferenceAlias Property ScoutsManyMarshes Auto
{This quest's own alias (Unique Actor), filled when the quest starts. It holds Shahvee since 30 Dec; the name
is from when Scouts-Many-Marshes told the story, and stays so that running saves keep working. A property that
points straight at her would make the CK copy her into our plugin.}

Int Property WokeStage = 75 Auto
{The whisper has been heard.}

Float Property LookEvery = 1.5 Auto
{Seconds between two looks at the player.}

Int Property QuietLooks = 3 Auto
{The whisper comes after this many quiet looks in a row.}

Float Property WhisperAtMost = 20.0 Auto
{If the whisper hasn't ended after this many seconds, something stopped it: wait for quiet again.}

ObjectReference moth

; Quiet looks in a row.
Int quiet = 0

; The whisper has begun.
Bool bWhispers = False


; Stage 73 calls this, after it started the quest.
Function WaitForPlayer()
	RegisterForSingleUpdate(LookEvery)
EndFunction


Event OnUpdate()
	If MPM_MQ_Quest.GetStageDone(WokeStage)
		; The moth has had its time to fly off.
		RemoveMoth()
		Stop()
		Return
	EndIf

	If bWhispers
		; Still no stage 75: the whisper was stopped.
		MPM_MQ_WakingScene.Stop()
		RemoveMoth()
		bWhispers = False
		quiet = 0
	EndIf

	Actor player = Game.GetPlayer()
	If IsFree(player)
		quiet += 1
	Else
		quiet = 0
	EndIf
	If quiet < QuietLooks || PlayerIsTalking()
		RegisterForSingleUpdate(LookEvery)
		Return
	EndIf

	bWhispers = True
	; Before the scene starts, so stage 75's own call (MothFliesOff) is always the later one.
	RegisterForSingleUpdate(WhisperAtMost)
	ShowMoth(player)
	WhisperMarker.GetReference().MoveTo(player, 0.0, 0.0, 120.0)
	MPM_MQ_WakingScene.Start()
EndEvent


; Out of the Hall, not fighting, and in control.
Bool Function IsFree(Actor player)
	If player.IsDead() || player.IsInCombat() || player.IsInLocation(MPM_MQ_PinnedHallLocation)
		Return False
	EndIf
	Return Game.IsMovementControlsEnabled() && Game.IsFightingControlsEnabled()
EndFunction


; As in MPM_MQ_PlayerAliasScript: the small quest's alias looks for anyone who talks with the player.
Bool Function PlayerIsTalking()
	MPM_MQ_TalkCheck.Start()
	Bool talking = (MPM_MQ_TalkCheck.GetAlias(0) as ReferenceAlias).GetReference() != None
	MPM_MQ_TalkCheck.Stop()
	Return talking
EndFunction


; A Duskwing Moth just in front of the player's face.
Function ShowMoth(Actor player)
	Float angle = player.GetAngleZ()
	moth = player.PlaceAtMe(MPM_CritterMothDuskwing)
	moth.MoveTo(player, 70.0 * Math.Sin(angle), 70.0 * Math.Cos(angle), 115.0)
EndFunction


; Stage 75 calls this: Shahvee (see ScoutsManyMarshes above) for the Main Quest's alias, which is empty in a game that was
; running before that alias was made.
Function FindScouts(ReferenceAlias questAlias)
	ObjectReference scouts = ScoutsManyMarshes.GetReference()
	If scouts && !questAlias.GetReference()
		questAlias.ForceRefTo(scouts)
	EndIf
EndFunction


; Stage 75 calls this: the moth flies up and away, then is removed, and the quest stops.
Function MothFliesOff()
	If !IsRunning()
		Return
	EndIf
	If moth
		Float angle = Utility.RandomFloat(0.0, 360.0)
		moth.TranslateTo(moth.X + 900.0 * Math.Sin(angle), moth.Y + 900.0 * Math.Cos(angle), moth.Z + 400.0, 0.0, 0.0, angle, 180.0, 180.0)
	EndIf
	RegisterForSingleUpdate(8.0)
EndFunction


Function RemoveMoth()
	If moth
		moth.Disable(True)
		moth.Delete()
		moth = None
	EndIf
EndFunction
