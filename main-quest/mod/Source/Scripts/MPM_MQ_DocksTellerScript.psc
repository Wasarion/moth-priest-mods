Scriptname MPM_MQ_DocksTellerScript extends ObjectReference
{The box over Windhelm's docks (The Last Dusk, piece G2), a second script beside MPM_MQ_DocksTriggerScript.
Each time the player comes onto the docks, from stage 75:
- until stage 85 it picks who tells Kota-Wasseek's story (the alias Teller of the Main Quest, which is
  Protected): Shahvee, or if she is dead Scouts-Many-Marshes, Neetrenaza, or else Stands-In-Shallows;
- until stage 82 it lets the player into the Argonian Assemblage, where they sleep at night: the cell is made public and its
  door unlocked (the door locks itself again later, so this is done each time).
After stage 82 the cell is made private again, the next time the player comes onto the docks.
The four come from the song's quest (MPM_MQ_DockSong), which the other script starts: no property points at
a vanilla person. Vanilla only (no SKSE).}

Quest Property MPM_MQ_Quest Auto
{The Main Quest.}

Quest Property MPM_MQ_DockSong Auto
{The song's quest: its aliases hold the dockworkers.}

ReferenceAlias Property Teller Auto
{The Main Quest's alias Teller: whoever answers the player's questions about the song.}

ReferenceAlias Property ScoutsManyMarshes Auto
ReferenceAlias Property Neetrenaza Auto
ReferenceAlias Property StandsInShallows Auto
{The song quest's aliases, in the order they are asked.}

ObjectReference Property AssemblageDoor Auto
{The Argonian Assemblage's door on the docks.}

Cell Property AssemblageCell Auto
{The Argonian Assemblage.}

Int Property FromStage = 75 Auto
{Luna's whisper sent the player to Windhelm.}

Int Property ToldStage = 82 Auto
{The player knows the story.}

Int Property HasItStage = 85 Auto
{The player has the lexicon: nothing more to tell.}


Event OnTriggerEnter(ObjectReference akActionRef)
	If akActionRef != Game.GetPlayer()
		Return
	EndIf
	If !MPM_MQ_Quest.GetStageDone(FromStage)
		Return
	EndIf
	If MPM_MQ_Quest.GetStageDone(ToldStage)
		AssemblageCell.SetPublic(False)
	Else
		AssemblageCell.SetPublic(True)
		AssemblageDoor.Lock(False)
	EndIf
	If MPM_MQ_Quest.GetStageDone(HasItStage)
		Return
	EndIf
	Int waited = 0
	While !MPM_MQ_DockSong.IsRunning() && waited < 20		; the other script starts it
		Utility.Wait(0.5)
		waited += 1
	EndWhile
	PickTeller()
EndEvent


Function PickTeller()
	Actor now = Teller.GetActorRef()
	If now && !now.IsDead()
		Return
	EndIf
	; Shahvee is the song quest's alias 4. No property: a running save would not fill a new one.
	Actor next = Living(MPM_MQ_DockSong.GetAlias(4) as ReferenceAlias)
	If !next
		next = Living(ScoutsManyMarshes)
	EndIf
	If !next
		next = Living(Neetrenaza)
	EndIf
	If !next
		next = Living(StandsInShallows)
	EndIf
	If next
		Teller.ForceRefTo(next)
	Else
		Teller.Clear()
	EndIf
EndFunction


Actor Function Living(ReferenceAlias candidate)
	Actor who = candidate.GetActorRef()
	If who && !who.IsDead()
		Return who
	EndIf
	Return None
EndFunction
