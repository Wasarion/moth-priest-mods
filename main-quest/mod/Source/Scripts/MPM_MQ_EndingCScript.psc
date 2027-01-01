Scriptname MPM_MQ_EndingCScript extends Quest
{Ending C, the sealed casing (The Last Dusk, piece I2, stages 130 and 135), on the quest MPM_MQ_EndingC.
1. Begin: Hermaeus Mora has said his last line. The casing is his, the writ goes blank, the player has his
   gift, stage 130.
2. LunaSpoke: the player has talked to Luna in the library. She and Jodanya stand still (the package
   MPM_MQ_EndingCStand), and once both are near and no menu is open, the scene MPM_MQ_EndingCScene plays:
   Jodanya's lines, then the moths come and Velenne speaks once through Luna.
3. SceneOver: Luna's Wing Dust, stage 135, the end of the quest.
This quest's own stages: 10 Luna has spoken, 20 the scene is over. Vanilla only (no SKSE).}

Quest Property MPM_MQ_Quest Auto
{The Main Quest.}

MPM_MQ_ChoiceScript Property MPM_MQ_KagrBthar Auto
{Takes the casing, blanks the writ.}

MPM_MQ_MoraScript Property MPM_MQ_Mora Auto

Quest Property MPM_MQ_After Auto
{The cleaning up after every ending (I5). May stay empty until I5 is built.}

SPELL Property MPM_MQ_MoraRemembers Auto
{Mora's gift, an ability: "I Will Remember You".}

Scroll Property MPM_MQ_WingDustItem Auto
{Some of Luna's Wing Dust.}

Int Property WingDustCount = 5 Auto

Scene Property MPM_MQ_EndingCScene Auto

ReferenceAlias Property Luna Auto
ReferenceAlias Property Jodanya Auto
ReferenceAlias Property VoiceMarker Auto
{The Main Quest's WhisperMarker: speaks Velenne's line at Luna's head.}

ReferenceAlias Property MainLuna Auto
{The alias Luna of the Main Quest: MPM_MQ_LunaAliasScript there makes the moths.}

Cell Property MPM_MQ_LibraryCell Auto

ObjectReference Property MPM_MQ_JodanyaBed Auto
{Where Jodanya is put if she stands at her door outside.}

Float Property Near = 1000.0 Auto

Int Property TellStage = 130 Auto
Int Property ToldStage = 135 Auto
Int Property EndStage = 200 Auto

Bool bStarted = False


; The end of Mora's last line calls this, right after Start().
Function Begin()
	If MPM_MQ_Quest.GetStageDone(TellStage) || MPM_MQ_KagrBthar.EndingBegun()
		Return
	EndIf
	MPM_MQ_KagrBthar.HandOver(True)
	MPM_MQ_Quest.SetStage(TellStage)
	NewPage()
	ShowPage()
	MPM_MQ_KagrBthar.BlankWrit()
	Game.GetPlayer().AddSpell(MPM_MQ_MoraRemembers)
	MPM_MQ_Mora.Leave()
EndFunction


; The book in the pack is changed for the one that tells of the brass box. It has the same script, so it still
; leads the player out of the Hall. Found by form ID, because a save keeps the properties this script had when
; the quest began.
Function NewPage()
	Book old = Game.GetFormFromFile(0x000001CA, "Moth Priest - The Last Dusk.esp") as Book
	Book brass = Game.GetFormFromFile(0x00000F78, "Moth Priest - The Last Dusk.esp") as Book
	If !old || !brass
		Return
	EndIf
	; The Main Quest's alias IndexBook.
	ReferenceAlias held = MPM_MQ_Quest.GetAlias(24) as ReferenceAlias
	If held
		held.Clear()
	EndIf
	Actor player = Game.GetPlayer()
	Int n = player.GetItemCount(old)
	If n > 0
		player.RemoveItem(old, n, True)
	EndIf
	player.AddItem(brass, 1, True)
EndFunction


; What he says about the box, written in the book: a message box, once the talk's menu is closed. One sentence
; more if the eye on the casing was ever turned (MPM_MQ_EyeTurned_Bool).
Function ShowPage()
	Utility.Wait(0.5)
	Int page = 0x00000F7C
	If (Game.GetFormFromFile(0x0000083E, "Moth Priest - The Last Dusk.esp") as GlobalVariable).GetValueInt() == 1
		page = 0x00000F7D
	EndIf
	(Game.GetFormFromFile(page, "Moth Priest - The Last Dusk.esp") as Message).Show()
EndFunction


; The end of Luna's lines calls this.
Function LunaSpoke()
	If GetStageDone(10)
		Return
	EndIf
	SetStage(10)
	BringJodanya()
	Stand()
	RegisterForSingleUpdate(2.0)
EndFunction


; In the evening she stands at her door outside, or she fled there from a fight. While the player is inside,
; nobody sees her come in.
Function BringJodanya()
	Actor keeper = Jodanya.GetActorReference()
	If keeper && keeper.GetParentCell() != MPM_MQ_LibraryCell && Game.GetPlayer().GetParentCell() == MPM_MQ_LibraryCell
		; A marker on the open floor of the hall, found by form ID, because a save keeps the properties this
		; script had when the quest began. On the bed itself she would stand on top of it.
		ObjectReference spot = Game.GetFormFromFile(0x00000D82, "Moth Priest - The Last Dusk.esp") as ObjectReference
		If !spot
			spot = MPM_MQ_JodanyaBed
		EndIf
		keeper.MoveTo(spot)
	EndIf
EndFunction


; Somebody essential who is down stays down, even with full health, until their health changes once more
; (seen in the game, I4). So a scratch, and its healing.
Function GetUp(Actor who)
	If who && who.IsBleedingOut() && !Game.GetPlayer().IsInCombat()
		who.DamageActorValue("Health", 1.0)
		who.RestoreActorValue("Health", 1000.0)
	EndIf
EndFunction


Function Stand()
	Luna.TryToEvaluatePackage()
	Jodanya.TryToEvaluatePackage()
EndFunction


Event OnUpdate()
	If !GetStageDone(10) || GetStageDone(20)
		Return
	EndIf
	If !MPM_MQ_EndingCScene.IsPlaying()
		If bStarted
			; It broke off (the player left, a fight). Tidy up and play it again.
			bStarted = False
			VelenneGoes()
		ElseIf Ready(Luna.GetActorReference()) && Ready(Jodanya.GetActorReference()) && !Utility.IsInMenuMode() && !Game.GetPlayer().IsInCombat()
			bStarted = True
			; Before the scene: a voice that is far away gets no subtitle.
			VoiceMarker.GetReference().MoveTo(Luna.GetActorReference(), 0.0, 0.0, 110.0)
			MPM_MQ_EndingCScene.Start()
		Else
			BringJodanya()
			GetUp(Luna.GetActorReference())
			GetUp(Jodanya.GetActorReference())
			Stand()
		EndIf
	EndIf
	RegisterForSingleUpdate(2.0)
EndEvent


; In the library, near the player, on their feet, awake and free. Someone who sits doesn't begin a line.
Bool Function Ready(Actor who)
	Actor player = Game.GetPlayer()
	If !who || who.GetParentCell() != MPM_MQ_LibraryCell || player.GetParentCell() != MPM_MQ_LibraryCell
		Return False
	EndIf
	Return who.GetDistance(player) < Near && who.GetSitState() == 0 && who.GetSleepState() == 0 && !who.IsBleedingOut() && !who.IsInCombat() && !who.IsInDialogueWithPlayer()
EndFunction


; The scene's second phase calls this as it begins.
Function VelenneComes()
	(MainLuna as MPM_MQ_LunaAliasScript).CoverWithMoths(Luna.GetActorReference())
EndFunction


; The end of Velenne's line calls this.
Function VelenneGoes()
	(MainLuna as MPM_MQ_LunaAliasScript).MothsFlyOff()
EndFunction


; The scene's last phase calls this as it ends.
Function SceneOver()
	If GetStageDone(20)
		Return
	EndIf
	SetStage(20)
	Game.GetPlayer().AddItem(MPM_MQ_WingDustItem, WingDustCount)
	MPM_MQ_Quest.SetStage(ToldStage)
	MPM_MQ_Quest.SetStage(EndStage)
	If MPM_MQ_After
		MPM_MQ_After.Start()
	EndIf
	Luna.TryToEvaluatePackage()
	Jodanya.TryToEvaluatePackage()
EndFunction
