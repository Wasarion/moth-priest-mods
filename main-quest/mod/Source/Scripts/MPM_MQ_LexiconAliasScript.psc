Scriptname MPM_MQ_LexiconAliasScript extends ReferenceAlias
{The alias Lexicon of the Main Quest (The Last Dusk, piece G3, stages 82 to 85): the Dwemer lexicon that
Kota-Wasseek sent north. The alias is a Quest Object, so whatever it holds can't be sold or dropped.
- Stage 82 (Show): if Calixto is alive, his copy goes on display in his House of Curiosities, and the alias
  holds it, so objective 82 points at it. It belongs to him: taking it is stealing.
- The player takes it from the shelf: OnContainerChanged sets stage 85.
- Calixto sells it (Sell), or Scouts-Many-Marshes gives it when Calixto is dead (Give): a new lexicon is made
  and put in the pack, and the one on display goes away. So there is only ever one.
- Stage 85 (Finish): no more songs on the docks, and the display goes if it is still on the shelf.
Vanilla only (no SKSE).}

MiscObject Property MPM_MQ_Lexicon Auto
{The item, Dwemer Lexicon.}

ObjectReference Property MPM_MQ_LexiconDisplayRef Auto
{The lexicon on Calixto's shelf: Initially Disabled, owned by Calixto.}

ObjectReference Property MPM_MQ_LexiconCardRef Auto
{Its little card beside it.}

ActorBase Property Calixto Auto
{Calixto Corrium. Dead means "gone".}

Quest Property MPM_MQ_DockSong Auto
{The song on the docks (G1): it ends at stage 85.}

MiscObject Property Gold001 Auto
{Septims.}

Quest Property DialogueFavorGeneric Auto
{The game's favour quest: its FavorDialogueScript gives the Speech skill its due for a persuasion.}

Int Property LowPriceStage = 83 Auto
{Quiet: Calixto was talked down to the lower price.}

Int Property HasItStage = 85 Auto
{The player has the lexicon.}


; Stage 82: the lexicon goes on display, if Calixto is there to sell it.
Function Show()
	If Calixto.GetDeadCount() > 0 || GetOwningQuest().GetStageDone(HasItStage)
		Return
	EndIf
	ForceRefTo(MPM_MQ_LexiconDisplayRef)
	MPM_MQ_LexiconDisplayRef.Enable()
	MPM_MQ_LexiconCardRef.Enable()
EndFunction


; Calixto's answer to "I'll take it": he gets the gold, the player the lexicon.
Function Sell(Actor akSeller, Int aiPrice)
	Game.GetPlayer().RemoveItem(Gold001, aiPrice, False, akSeller)
	Give()
EndFunction


; Calixto's answer to a persuasion that worked.
Function Persuaded(Actor akSpeaker)
	(DialogueFavorGeneric as FavorDialogueScript).Persuade(akSpeaker)
	GetOwningQuest().SetStage(LowPriceStage)
EndFunction


; A new lexicon in the pack, held by this alias. Stage 85 then takes the display away.
Function Give()
	Quest owner = GetOwningQuest()
	If owner.GetStageDone(HasItStage)
		Return
	EndIf
	Actor player = Game.GetPlayer()
	ObjectReference lexicon = player.PlaceAtMe(MPM_MQ_Lexicon)
	ForceRefTo(lexicon)
	player.AddItem(lexicon, 1)
	If !owner.GetStageDone(HasItStage)
		owner.SetStage(HasItStage)
	EndIf
EndFunction


; Stage 85.
Function Finish()
	MPM_MQ_DockSong.Stop()
	If GetReference() != MPM_MQ_LexiconDisplayRef		; the shelf's copy wasn't the one taken
		MPM_MQ_LexiconDisplayRef.Disable()
		MPM_MQ_LexiconCardRef.Disable()
	EndIf
EndFunction


; Taken from the shelf, or put in the pack by Give.
Event OnContainerChanged(ObjectReference akNewContainer, ObjectReference akOldContainer)
	If akNewContainer == Game.GetPlayer() && !GetOwningQuest().GetStageDone(HasItStage)
		GetOwningQuest().SetStage(HasItStage)
	EndIf
EndEvent
