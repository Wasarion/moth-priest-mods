Scriptname MPM_MQ_UlpiusMorthalScript extends Quest
{Brother Ulpius lives in Morthal after the bridge (The Last Dusk, piece G6, after stage 87), on the quest
MPM_MQ_UlpiusMorthal. MPM_MQ_BridgeScript starts this quest and calls Begin() once Ulpius has given the
player the Elders' reply and has been let go; if he is dead, or killed there, it never starts.
- Walking: he walks off toward Morthal. Once he is out of sight (the player indoors, in another world,
  or far off), he is moved there: outside Solvig's house by day, into Moorside Inn by night. If the
  player is looking at that place, he is moved to the other one and walks over. A player who walks
  with him all the way sees him arrive.
- Home: he has left the Cult (out of its faction). The quest's packages keep him there:
  MPM_MQ_UlpiusMorthalDay8x12 outside Solvig's house from 8 to 20, MPM_MQ_UlpiusMorthalInn at the inn
  the rest of the time (a copy of the game's own dunFrostmereCrypt_EisaLeaves: Eisa lives at that inn).
  His one greeting is the topic MPM_MQ_UlpiusMorthalHellos.
Part I (he leaves Skyrim by ship) stops this quest. Vanilla only (no SKSE).}

ReferenceAlias Property Ulpius Auto
{The Main Quest's alias 14, as an external alias: the packages sit on it.}

ObjectReference Property DayMarker Auto
{MPM_MQ_AmbushMarker, in front of Solvig's house: where he stands by day.}

ObjectReference Property InnMarker Auto
{The game's marker in the middle of Moorside Inn (the one its location and Eisa's package use).}

Faction Property MPM_MQ_CultAmbushFaction Auto
{The Cult's faction: he is done with them.}

GlobalVariable Property GameHour Auto

Float Property DayStart = 8.0 Auto
Float Property DayEnd = 20.0 Auto
{The same hours as MPM_MQ_UlpiusMorthalDay8x12.}

Float Property HomeDistance = 2000.0 Auto
{Nearer than this to either marker, he has arrived by himself.}

Float Property OutOfSightDistance = 4000.0 Auto
{Outdoors in the same world, farther than this from the player is out of sight (as in MPM_MQ_BridgeScript).}


; MPM_MQ_BridgeScript calls this, right after Start().
Function Begin()
	GotoState("Walking")
	RegisterForSingleUpdate(5.0)
EndFunction

State Walking
	Event OnUpdate()
		Actor man = Ulpius.GetActorReference()
		If !man || man.IsDead()
			GotoState("Home")
			Return
		EndIf
		Bool away = OutOfSight(man)
		If !away && man.GetDistance(DayMarker) > HomeDistance && man.GetDistance(InnMarker) > HomeDistance
			RegisterForSingleUpdate(5.0)
			Return
		EndIf
		; where he should be at this hour, unless the player is looking at that place: then he
		; appears at the other one and walks over, so the player sees him arrive
		ObjectReference there = InnMarker
		ObjectReference other = DayMarker
		If IsDay()
			there = DayMarker
			other = InnMarker
		EndIf
		If away && PlayerSees(there)
			there = other
			If PlayerSees(there)
				RegisterForSingleUpdate(5.0)
				Return
			EndIf
		EndIf
		GotoState("Home")
		man.RemoveFromFaction(MPM_MQ_CultAmbushFaction)
		If away
			man.MoveTo(there)
		EndIf
		man.EvaluatePackage()
	EndEvent
EndState

State Home
	Event OnUpdate()
	EndEvent
EndState


; Out of sight: the player is somewhere else (inside, or in another world such as Windhelm's city),
; or far away. Is3DLoaded alone isn't enough: the game keeps him loaded for a while after the player
; has gone indoors (seen in G6's test).
Bool Function OutOfSight(Actor man)
	Actor player = Game.GetPlayer()
	If !man.Is3DLoaded()
		Return True
	EndIf
	If player.IsInInterior() || man.IsInInterior()
		Return player.GetParentCell() != man.GetParentCell()
	EndIf
	Return player.GetWorldSpace() != man.GetWorldSpace() || player.GetDistance(man) > OutOfSightDistance
EndFunction

; The player could see this place: in the same room, or outdoors in the same world and near it.
Bool Function PlayerSees(ObjectReference place)
	Actor player = Game.GetPlayer()
	If player.IsInInterior() || place.IsInInterior()
		Return player.GetParentCell() == place.GetParentCell()
	EndIf
	Return player.GetWorldSpace() == place.GetWorldSpace() && player.GetDistance(place) < OutOfSightDistance
EndFunction

Bool Function IsDay()
	Float hour = GameHour.GetValue()
	Return hour >= DayStart && hour < DayEnd
EndFunction
