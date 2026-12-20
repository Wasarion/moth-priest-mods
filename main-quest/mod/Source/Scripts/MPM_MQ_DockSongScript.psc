Scriptname MPM_MQ_DockSongScript extends Quest
{The Blind One Who Walked, the work song of Windhelm's docks (The Last Dusk, piece G1, stage 80).
The box over the docks (MPM_MQ_DocksTriggerScript) starts this quest from stage 75 on. While the player is
on the docks by day, the Argonian dockworkers sing: one leads, the others answer "ho". They keep working:
the scenes hold only lines, no packages.
Each verse is a scene of its own, so before every verse this script looks again who is there and whether it
is a good moment. The leader is the living man nearest to the player, because the game shows no subtitle for
a voice more than about 1200 units away. The first verse and its chorus set stage 80. After the third verse
they rest for some hours, then sing again. Stage 85 ends it for good.
Vanilla only (no SKSE).}

Quest Property MPM_MQ_Quest Auto
{The Main Quest.}

Quest Property MPM_MQ_TalkCheck Auto
{A small quest whose one alias (Talker) finds whoever is talking with the player.}

Scene Property MPM_MQ_DockSongScene1 Auto
{The first verse and the chorus. Its last line calls FirstVerseSung.}

Scene Property MPM_MQ_DockSongScene2 Auto
{The second verse.}

Scene Property MPM_MQ_DockSongScene3 Auto
{The third verse, with the last chorus.}

ReferenceAlias Property ScoutsManyMarshes Auto
{The four dockworkers: Unique Actor aliases, so a dead or missing one is only an empty alias.}

ReferenceAlias Property Neetrenaza Auto

ReferenceAlias Property StandsInShallows Auto

ReferenceAlias Property Shahvee Auto

ReferenceAlias Property Leader Auto
{Who sings the lines. Filled before each verse.}

ReferenceAlias Property Answer1 Auto
{Who answers "ho". Filled before each verse.}

ReferenceAlias Property Answer2 Auto
{A second one who answers. Empty when only two are there.}

Int Property HeardStage = 80 Auto
{The player has heard the first verse.}

Int Property EndStage = 85 Auto
{The player has the lexicon: no more songs.}

Float Property FirstHour = 9.0 Auto
{All four are at work from 9 to 19.}

Float Property LastHour = 19.0 Auto

Float Property LookEvery = 4.0 Auto
{Seconds between two looks at the docks.}

Float Property LeadWithin = 1000.0 Auto
{The leader must be this near to the player for a verse to begin.}

Float Property AnswerWithin = 4000.0 Auto
{Those who answer must be this near to the player.}

Float Property TooFar = 2200.0 Auto
{A verse stops when the player is this far from the leader.}

Float Property RestHours = 3.0 Auto
{Game hours between two whole songs.}

; The box the player is in, or None.
ObjectReference docks

; A verse is being sung, or about to be.
Bool bSinging = False

; The next verse: 0, 1 or 2.
Int nextVerse = 0

; Game time (in days) until which they rest.
Float restUntil = 0.0


; The box calls this when the player comes.
Function PlayerCame(ObjectReference akDocks)
	docks = akDocks
	If !bSinging
		nextVerse = 0
		RegisterForSingleUpdate(1.0)
	EndIf
EndFunction


; The box calls this when the player leaves.
Function PlayerLeft()
	docks = None
EndFunction


; The end of the first chorus calls this.
Function FirstVerseSung()
	If !MPM_MQ_Quest.GetStageDone(HeardStage)
		MPM_MQ_Quest.SetStage(HeardStage)
	EndIf
EndFunction


Event OnUpdate()
	If MPM_MQ_Quest.GetStageDone(EndStage)
		docks = None
		Stop()
		Return
	EndIf
	If bSinging
		Return
	EndIf
	If !OnDocks()
		; The box starts this again when the player comes back.
		docks = None
		Return
	EndIf

	bSinging = True
	If IsGoodMoment() && FillSingers()
		If SingToEnd(VerseScene(nextVerse))
			nextVerse += 1
			If nextVerse > 2
				nextVerse = 0
				restUntil = Utility.GetCurrentGameTime() + RestHours / 24.0
			EndIf
		EndIf
	EndIf
	bSinging = False
	RegisterForSingleUpdate(LookEvery)
EndEvent


; Leaving by fast travel or through a door may not tell the box, so this looks for itself.
Bool Function OnDocks()
	Actor player = Game.GetPlayer()
	Return docks && !player.IsInInterior() && docks.Is3DLoaded()
EndFunction


; By day, rested, and the player neither fights nor talks with anyone.
Bool Function IsGoodMoment()
	Float now = Utility.GetCurrentGameTime()
	Float hour = (now - Math.Floor(now)) * 24.0
	If now < restUntil || hour < FirstHour || hour >= LastHour
		Return False
	EndIf
	If Game.GetPlayer().IsInCombat()
		Return False
	EndIf
	Return !PlayerIsTalking()
EndFunction


; As in MPM_MQ_WakingScript: the small quest's alias looks for anyone who talks with the player.
Bool Function PlayerIsTalking()
	MPM_MQ_TalkCheck.Start()
	Bool talking = (MPM_MQ_TalkCheck.GetAlias(0) as ReferenceAlias).GetReference() != None
	MPM_MQ_TalkCheck.Stop()
	Return talking
EndFunction


; Picks the leader and one or two who answer. False when there aren't two singers near enough.
Bool Function FillSingers()
	Actor[] workers = New Actor[4]
	workers[0] = ScoutsManyMarshes.GetReference() as Actor
	workers[1] = Neetrenaza.GetReference() as Actor
	workers[2] = StandsInShallows.GetReference() as Actor
	workers[3] = Shahvee.GetReference() as Actor

	; The three men share one voice, so any of them can lead. Shahvee only answers.
	Int lead = Nearest(workers, 3, LeadWithin)
	If lead < 0
		Return False
	EndIf
	Actor leadActor = workers[lead]
	workers[lead] = None

	Int first = Nearest(workers, 4, AnswerWithin)
	If first < 0
		Return False
	EndIf
	Actor firstActor = workers[first]
	workers[first] = None

	Leader.ForceRefTo(leadActor)
	Answer1.ForceRefTo(firstActor)
	Int second = Nearest(workers, 4, AnswerWithin)
	If second < 0
		Answer2.Clear()
	Else
		Answer2.ForceRefTo(workers[second])
	EndIf
	Return True
EndFunction


; The nearest of the first HowMany workers who can sing now, or -1.
Int Function Nearest(Actor[] akWorkers, Int HowMany, Float Within)
	Actor player = Game.GetPlayer()
	Int found = -1
	Float best = Within
	Int i = 0
	While i < HowMany
		If akWorkers[i] && CanSing(akWorkers[i])
			Float distance = player.GetDistance(akWorkers[i])
			If distance < best
				best = distance
				found = i
			EndIf
		EndIf
		i += 1
	EndWhile
	Return found
EndFunction


Bool Function CanSing(Actor akWorker)
	If akWorker.IsDead() || akWorker.IsDisabled() || !akWorker.Is3DLoaded()
		Return False
	EndIf
	If akWorker.IsInCombat() || akWorker.IsBleedingOut() || akWorker.IsUnconscious()
		Return False
	EndIf
	Return akWorker.GetSleepState() == 0 && akWorker.GetCurrentScene() == None
EndFunction


Scene Function VerseScene(Int Which)
	If Which == 0
		Return MPM_MQ_DockSongScene1
	ElseIf Which == 1
		Return MPM_MQ_DockSongScene2
	EndIf
	Return MPM_MQ_DockSongScene3
EndFunction


; Plays one verse. Stops it, and returns False, if the player walks off, fights, or has the lexicon.
Bool Function SingToEnd(Scene akVerse)
	akVerse.Start()
	Float waited = 0.0
	While !akVerse.IsPlaying() && waited < 3.0
		Utility.Wait(0.1)
		waited += 0.1
	EndWhile
	If !akVerse.IsPlaying()
		Return False
	EndIf

	Actor player = Game.GetPlayer()
	ObjectReference singer = Leader.GetReference()
	While akVerse.IsPlaying()
		If player.IsInCombat() || player.GetDistance(singer) > TooFar || MPM_MQ_Quest.GetStageDone(EndStage)
			akVerse.Stop()
			Return False
		EndIf
		Utility.Wait(0.5)
	EndWhile
	Return True
EndFunction
