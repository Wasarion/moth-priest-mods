Scriptname MPM_MQ_WaterfallCultScript extends Quest
{The Cult at the waterfall (The Last Dusk, piece H7), on the quest MPM_MQ_KagrBthar.
A player who never crossed Windhelm's bridge (stage 85 done, 87 not) meets the same men before the door of
Kagr-Bthar instead. When the player comes near the ruin, and the place in front of the door is out of
sight, this script points the bridge quest's alias Marker at MPM_MQ_WaterfallMarker and moves the four men
there. Everything after that is the bridge quest's own (MPM_MQ_BridgeScript): the first line, the fight,
the letter, stage 87.
This quest's own stage 20: the men have moved. It chooses the journal text of stage 87.
The bridge quest is found by its form ID and its script is not changed, so saves in which it already runs
keep working. Vanilla only (no SKSE).}

Quest Property MPM_MQ_Quest Auto
{The Main Quest.}

ObjectReference Property MPM_MQ_WaterfallMarker Auto
{Where they wait, before the door below the falls.}

Location Property MPM_MQ_KagrBtharLocation Auto
{The ruin: a player inside can't see the falls.}

Float Property ComeDistance = 8000.0 Auto
{Nearer than this to the marker, the player is on the way to the ruin (about two cells).}

Float Property OutOfSight = 4000.0 Auto
{Farther than this, the men may be moved (as in MPM_MQ_BridgeScript).}

Float Property LookDistance = 30000.0 Auto
{Nearer than this, look often.}

Int Property LexiconStage = 85 Auto
Int Property BridgeStage = 87 Auto
Int Property MovedStage = 20 Auto
{This quest's own stage: the men wait at the falls.}


; The quest starts at stage 85.
Event OnInit()
	RegisterForSingleUpdate(5.0)
EndEvent


Event OnUpdate()
	If MPM_MQ_Quest.GetStageDone(BridgeStage) || GetStageDone(MovedStage) || !IsRunning()
		Return		; nothing more to do, ever
	EndIf
	Actor player = Game.GetPlayer()
	Bool inside = player.IsInLocation(MPM_MQ_KagrBtharLocation)
	Float away = 100000.0
	If !inside && player.GetWorldSpace() == MPM_MQ_WaterfallMarker.GetWorldSpace()
		away = player.GetDistance(MPM_MQ_WaterfallMarker)
	EndIf
	If MPM_MQ_Quest.GetStageDone(LexiconStage) && (inside || (away < ComeDistance && away > OutOfSight)) && Move()
		Return
	EndIf
	If inside || away < LookDistance
		RegisterForSingleUpdate(2.0)
	Else
		RegisterForSingleUpdate(10.0)
	EndIf
EndEvent


; Points the bridge quest at the falls and brings the men. False if they are busy (the scene or the fight
; has begun), or if that quest doesn't run.
Bool Function Move()
	Quest q = Game.GetFormFromFile(0x000002F6, "Moth Priest - The Last Dusk.esp") as Quest
	If !q || !q.IsRunning()
		Return False
	EndIf
	MPM_MQ_BridgeScript bridge = q as MPM_MQ_BridgeScript
	String now = bridge.GetState()
	If now != "Setup" && now != "Arriving" && now != "Waiting"
		Return False
	EndIf
	SetStage(MovedStage)
	bridge.Marker.ForceRefTo(MPM_MQ_WaterfallMarker)
	; Switched off, they are still on their way: the bridge script brings them to its marker itself.
	; The same places behind the speaker as there.
	Bring(bridge.Speaker, 0.0, 0.0)
	Bring(bridge.Man1, -90.0, -130.0)
	Bring(bridge.Man2, 90.0, -130.0)
	Bring(bridge.Man3, 0.0, -230.0)
	Return True
EndFunction


Function Bring(ReferenceAlias who, Float dx, Float dy)
	Actor person = who.GetActorReference()
	If person && !person.IsDisabled() && !person.IsDead()
		person.MoveTo(MPM_MQ_WaterfallMarker, dx, dy, 0.0)
		person.EvaluatePackage()
	EndIf
EndFunction
