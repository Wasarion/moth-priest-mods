;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
;NEXT FRAGMENT INDEX 80
Scriptname QF_MPM_MQ_Quest_00000D65 Extends Quest Hidden

;BEGIN ALIAS PROPERTY MothPriest
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_MothPriest Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY SolvigLetter
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_SolvigLetter Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY Luna
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_Luna Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY CultSword3
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_CultSword3 Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY MillMarker
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_MillMarker Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY LampMarker
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_LampMarker Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY ScoutsManyMarshes
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_ScoutsManyMarshes Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY Jodanya
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_Jodanya Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY Dexion
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_Dexion Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY SolitudeMarker
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_SolitudeMarker Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY Player
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_Player Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY MorthalLoc
;ALIAS PROPERTY TYPE LocationAlias
LocationAlias Property Alias_MorthalLoc Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY Aurelian
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_Aurelian Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY Lexicon
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_Lexicon Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY AmbushMarker
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_AmbushMarker Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY CultSword1
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_CultSword1 Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY Teller
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_Teller Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY Ulpius
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_Ulpius Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY SeveranBody
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_SeveranBody Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY Nelacar
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_Nelacar Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY MorthalMarker
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_MorthalMarker Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY Waterfall
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_Waterfall Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY LunaLetter
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_LunaLetter Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY CultSword2
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_CultSword2 Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY WhisperMarker
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_WhisperMarker Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY UlpiusGuard
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_UlpiusGuard Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY Solvig
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_Solvig Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY IndexBook
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_IndexBook Auto
;END ALIAS PROPERTY

;BEGIN ALIAS PROPERTY CultWrit
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_CultWrit Auto
;END ALIAS PROPERTY

;BEGIN FRAGMENT Fragment_55
Function Fragment_55()
;BEGIN CODE
SetObjectiveCompleted(73)
MPM_MQ_Waking.FindScouts(Alias_ScoutsManyMarshes)
SetObjectiveDisplayed(75)
MPM_MQ_Waking.MothFliesOff()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_17
Function Fragment_17()
;BEGIN CODE
If GetStage() < 50
SetObjectiveDisplayed(40, False)
SetObjectiveDisplayed(45)
EndIf
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_25
Function Fragment_25()
;BEGIN CODE
MPM_MQ_CultAmbushFaction.SetEnemy(PlayerFaction)
If !Alias_Ulpius.GetActorReference().IsBleedingOut()
	Alias_Ulpius.GetActorReference().StartCombat(Game.GetPlayer())
EndIf
Alias_CultSword1.GetActorReference().StartCombat(Game.GetPlayer())
Alias_CultSword2.GetActorReference().StartCombat(Game.GetPlayer())
Alias_CultSword3.GetActorReference().StartCombat(Game.GetPlayer())
(Alias_Solvig as MPM_MQ_SolvigFightScript).Fight()
(Alias_Ulpius as MPM_MQ_UlpiusYieldScript).FightBegins()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_6
Function Fragment_6()
;BEGIN CODE
CompleteAllObjectives()
; No longer quest items: the player may put them away.
Alias_IndexBook.Clear()
Alias_CultWrit.Clear()
Alias_Lexicon.Clear()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_1
Function Fragment_1()
;BEGIN CODE
(Alias_Player as MPM_MQ_PlayerAliasScript).MothFliesOff()
(Alias_Player as MPM_MQ_PlayerAliasScript).StartDreamWait()
If GetStageDone(30)
  Return
EndIf
If IsObjectiveDisplayed(10)
  SetObjectiveCompleted(10)
EndIf
; Whispered in the sleep itself, the dream follows at once: nothing left to ask the player for.
If !(Alias_Player as MPM_MQ_PlayerAliasScript).IsDreamSleep()
  SetObjectiveDisplayed(20)
EndIf
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_44
Function Fragment_44()
;BEGIN CODE
Alias_Luna.GetActorReference().EvaluatePackage()
MPM_MQ_JodanyaRef.EvaluatePackage()
(Alias_Luna as MPM_MQ_LunaLibraryScript).StartLibraryWait()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_11
Function Fragment_11()
;BEGIN CODE
(Alias_Luna as MPM_MQ_LunaAliasScript).ShowNextObjective()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_62
Function Fragment_62()
;BEGIN CODE
SetObjectiveCompleted(82)
Alias_Waterfall.ForceRefTo(Game.GetFormFromFile(0x00016219, "Skyrim.esm") as ObjectReference)
SetObjectiveDisplayed(85)
Alias_Teller.Clear()
(Alias_Lexicon as MPM_MQ_LexiconAliasScript).Finish()
If MPM_MQ_Bridge.Start()
	(MPM_MQ_Bridge as MPM_MQ_BridgeScript).Begin()
EndIf
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_3
Function Fragment_3()
;BEGIN CODE
If GetStageDone(30)
  Return
EndIf
If IsObjectiveDisplayed(10)
  SetObjectiveCompleted(10)
EndIf
SetObjectiveDisplayed(25)
Alias_MorthalMarker.GetReference().AddToMap()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_15
Function Fragment_15()
;BEGIN CODE
(Alias_MothPriest as MPM_MQ_MothPriestAliasScript).Refused()
Alias_Ulpius.GetReference().Enable()
Alias_CultSword1.GetReference().Enable()
Alias_CultSword2.GetReference().Enable()
Alias_CultSword3.GetReference().Enable()
(Alias_Ulpius as MPM_MQ_UlpiusYieldScript).Guard()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_50
Function Fragment_50()
;BEGIN CODE
SetObjectiveCompleted(70)
SetObjectiveDisplayed(72)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_48
Function Fragment_48()
;BEGIN CODE
SetObjectiveCompleted(65)
ObjectReference indexCopy = Game.GetPlayer().PlaceAtMe(MPM_MQ_IndexOfLostThings)
Alias_IndexBook.ForceRefTo(indexCopy)
Game.GetPlayer().AddItem(indexCopy, 1)
MPM_MQ_IndexDeskRef.Disable()
SetObjectiveDisplayed(70)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_75
Function Fragment_75()
;BEGIN CODE
If IsObjectiveDisplayed(95) && !IsObjectiveCompleted(95)
	SetObjectiveCompleted(95)
EndIf
If IsObjectiveDisplayed(97)
	SetObjectiveCompleted(97)
EndIf
SetObjectiveDisplayed(100)
SetObjectiveDisplayed(101)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_76
Function Fragment_76()
;BEGIN CODE
SetObjectiveCompleted(100)
SetObjectiveDisplayed(101, False)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_77
Function Fragment_77()
;BEGIN CODE
SetObjectiveCompleted(101)
SetObjectiveDisplayed(100, False)
SetObjectiveDisplayed(120)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_78
Function Fragment_78()
;BEGIN CODE
SetObjectiveCompleted(100)
SetObjectiveDisplayed(101, False)
SetObjectiveDisplayed(130)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_79
Function Fragment_79()
;BEGIN CODE
SetObjectiveCompleted(130)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_74
Function Fragment_74()
;BEGIN CODE
If !GetStageDone(95)
	SetStage(95)
EndIf
SetObjectiveCompleted(95)
(Game.GetFormFromFile(0x00000319, "Moth Priest - Main Quest.esp") as MPM_MQ_ScrollQuestScript).GiveBoth()
If !GetStageDone(100)
	(Game.GetFormFromFile(0x00000319, "Moth Priest - Main Quest.esp") as MPM_MQ_KagrBtharScript).ToTheWayOut()
	SetObjectiveDisplayed(97)
EndIf
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_70
Function Fragment_70()
;BEGIN CODE
If IsObjectiveDisplayed(85) && !IsObjectiveCompleted(85)
	SetObjectiveCompleted(85)
EndIf
If IsObjectiveDisplayed(90) && !IsObjectiveCompleted(90)
	SetObjectiveCompleted(90)
EndIf
If IsObjectiveDisplayed(91) && !IsObjectiveCompleted(91)
	SetObjectiveDisplayed(91, False)
EndIf
If IsObjectiveDisplayed(93)
	SetObjectiveCompleted(93)
EndIf
(Game.GetFormFromFile(0x00000319, "Moth Priest - Main Quest.esp") as MPM_MQ_KagrBtharScript).ToTheScroll()
SetObjectiveDisplayed(95)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_72
Function Fragment_72()
;BEGIN CODE
If IsObjectiveDisplayed(85) && !IsObjectiveCompleted(85)
	SetObjectiveCompleted(85)
EndIf
If IsObjectiveDisplayed(90) && !IsObjectiveCompleted(90)
	SetObjectiveCompleted(90)
EndIf
If IsObjectiveDisplayed(91) && !IsObjectiveCompleted(91)
	SetObjectiveDisplayed(91, False)
EndIf
If IsObjectiveDisplayed(93)
	SetObjectiveCompleted(93)
EndIf
(Game.GetFormFromFile(0x00000319, "Moth Priest - Main Quest.esp") as MPM_MQ_KagrBtharScript).ToTheScroll()
SetObjectiveDisplayed(95)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_68
Function Fragment_68()
;BEGIN CODE
; The book is still open: Wait only goes on once it's closed, so the new objective doesn't cover the page.
Utility.Wait(0.1)
If !GetStageDone(91)
	SetStage(91)
EndIf
If IsObjectiveDisplayed(91) && !IsObjectiveCompleted(91)
	SetObjectiveCompleted(91)
EndIf
If !GetStageDone(95)
	SetObjectiveDisplayed(93)
	(Game.GetFormFromFile(0x00000319, "Moth Priest - Main Quest.esp") as MPM_MQ_KagrBtharScript).ToTheScroll()
EndIf
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_9
Function Fragment_9()
;BEGIN CODE
If IsObjectiveDisplayed(30)
  SetObjectiveCompleted(30)
EndIf
SetObjectiveDisplayed(32)

(Alias_Luna as MPM_MQ_LunaAliasScript).StartDarkWait()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_20
Function Fragment_20()
;BEGIN CODE
If IsObjectiveDisplayed(45)
SetObjectiveCompleted(45)
EndIf
If IsObjectiveDisplayed(40)
SetObjectiveCompleted(40)
EndIf
SetObjectiveDisplayed(50)
Actor ulpius = Alias_Ulpius.GetActorReference()
If ulpius.IsInCombat() || ulpius.IsBleedingOut()
	; Attacked from afar before the player came near: no words, the fight is on.
	SetStage(51)
Else
	MPM_MQ_AmbushScene.Start()
EndIf
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_27
Function Fragment_27()
;BEGIN CODE
MPM_MQ_WingDustScene.Start()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_60
Function Fragment_60()
;BEGIN CODE
SetObjectiveCompleted(75)
SetObjectiveCompleted(80)
(Alias_Lexicon as MPM_MQ_LexiconAliasScript).Show()
SetObjectiveDisplayed(82)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_4
Function Fragment_4()
;BEGIN CODE
(Alias_SolvigLetter as MPM_MQ_SolvigLetterScript).CancelLetter()

If IsObjectiveDisplayed(10)
  SetObjectiveCompleted(10)
EndIf
If IsObjectiveDisplayed(20) && !IsObjectiveCompleted(20)
  SetObjectiveDisplayed(20, False)
EndIf
If IsObjectiveDisplayed(22)
  SetObjectiveCompleted(22)
EndIf
If IsObjectiveDisplayed(25)
  SetObjectiveCompleted(25)
EndIf
SetObjectiveDisplayed(30)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_58
Function Fragment_58()
;BEGIN CODE
SetObjectiveCompleted(75)
SetObjectiveDisplayed(80)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_66
Function Fragment_66()
;BEGIN CODE
If IsObjectiveDisplayed(85) && !IsObjectiveCompleted(85)
	SetObjectiveCompleted(85)
EndIf
SetObjectiveCompleted(90)
If !GetStageDone(93) && !GetStageDone(95)
	SetObjectiveDisplayed(91)
	(Game.GetFormFromFile(0x00000319, "Moth Priest - Main Quest.esp") as MPM_MQ_KagrBtharScript).AtHerRoom()
EndIf
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_35
Function Fragment_35()
;BEGIN CODE
Alias_SolitudeMarker.ForceRefTo(SolitudeMapmarkerRef)
Alias_Luna.GetActorRef().EvaluatePackage()
If IsObjectiveDisplayed(55)
	SetObjectiveCompleted(55)
EndIf
SetObjectiveDisplayed(58)
SetObjectiveDisplayed(59)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_40
Function Fragment_40()
;BEGIN CODE
SetObjectiveCompleted(58)
SetObjectiveCompleted(59)
MPM_MQ_LibraryDoorOutside.Lock(False)
MPM_MQ_LibraryDoorOutside.SetOpen(True)
; First to the door, then the alias with her greeting. The other way round she began the talk where she stood (she is at her door already from 19:00 to 22:00), and MoveTo broke it off.
If !MPM_MQ_JodanyaRef.Is3DLoaded() || MPM_MQ_JodanyaRef.GetDistance(MPM_MQ_JodanyaDoorMarker) > 300.0
	MPM_MQ_JodanyaRef.MoveTo(MPM_MQ_JodanyaDoorMarker)
EndIf
Alias_Jodanya.ForceRefTo(MPM_MQ_JodanyaRef)
MPM_MQ_JodanyaRef.EvaluatePackage()
MPM_MQ_LibraryCell.SetPublic(True)
SetObjectiveDisplayed(60)
(Alias_Solvig as MPM_MQ_SolvigUpScript).GetUpForGood()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_33
Function Fragment_33()
;BEGIN CODE
(Alias_Luna as MPM_MQ_LunaNightScript).StartNightWait()
; The writ is still open: Wait only goes on once it's closed, so the new objective doesn't cover the page.
Utility.Wait(0.1)
If GetStageDone(53) && !GetStageDone(58)
	SetObjectiveDisplayed(55)
EndIf
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_0
Function Fragment_0()
;BEGIN CODE
SetObjectiveDisplayed(10)

(Alias_Player as MPM_MQ_PlayerAliasScript).StartNightWait()

(Alias_SolvigLetter as MPM_MQ_SolvigLetterScript).StartCourierWait()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_7
Function Fragment_7()
;BEGIN CODE
(Alias_Player as MPM_MQ_PlayerAliasScript).WakeFromDream()

If GetStageDone(30)
  Return
EndIf
If IsObjectiveDisplayed(10)
  SetObjectiveCompleted(10)
EndIf
If IsObjectiveDisplayed(20)
  SetObjectiveCompleted(20)
EndIf
SetObjectiveDisplayed(22)
Alias_MorthalMarker.GetReference().AddToMap()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_37
Function Fragment_37()
;BEGIN CODE
Alias_LampMarker.ForceRefTo(MPM_MQ_Lamp)
MPM_MQ_LunaHintScene.Start()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_46
Function Fragment_46()
;BEGIN CODE
SetObjectiveCompleted(60)
Alias_Nelacar.ForceRefTo(NelacarREF)
SetObjectiveDisplayed(65)
; The black book to look at goes to Nelacar's counter in the Frozen Hearth. It is moved there, so that
; the inn's own cell stays out of our plugin (many mods change that inn).
MPM_MQ_IndexDeskRef.MoveTo(WinterholdNelacarRoomMarker, -241.0, -27.0, 82.0, False)
MPM_MQ_IndexDeskRef.SetAngle(0.0, 0.0, 345.0)
MPM_MQ_IndexDeskRef.Enable()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_64
Function Fragment_64()
;BEGIN CODE
SetObjectiveCompleted(85)
SetObjectiveDisplayed(90)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_31
Function Fragment_31()
;BEGIN CODE
(Alias_Ulpius as MPM_MQ_UlpiusYieldScript).LetGo()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_52
Function Fragment_52()
;BEGIN CODE
SetObjectiveCompleted(72)
SetObjectiveDisplayed(73)
MPM_MQ_Waking.Start()
MPM_MQ_Waking.WaitForPlayer()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_13
Function Fragment_13()
;BEGIN CODE
(Alias_Luna as MPM_MQ_LunaAliasScript).ShowNextObjective()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_42
Function Fragment_42()
;BEGIN CODE
SetStage(62)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_2
Function Fragment_2()
;BEGIN CODE
If GetStageDone(30)

  Return
EndIf
If IsObjectiveDisplayed(10)
  SetObjectiveCompleted(10)
EndIf
SetObjectiveDisplayed(25)
Alias_MorthalMarker.GetReference().AddToMap()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_29
Function Fragment_29()
;BEGIN CODE
SetObjectiveCompleted(50)
SetObjectiveDisplayed(53)
(Alias_Ulpius as MPM_MQ_UlpiusYieldScript).Yield()

(Alias_Solvig as MPM_MQ_SolvigNightScript).GetUp()
If GetStageDone(55) && !GetStageDone(58)
	; The writ was read before he yielded.
	SetObjectiveDisplayed(55)
EndIf
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment

Scene Property MPM_MQ_AmbushScene  Auto  

Scene Property MPM_MQ_WingDustScene  Auto  

Faction Property MPM_MQ_CultAmbushFaction  Auto  

Faction Property PlayerFaction  Auto  

ObjectReference Property SolitudeMapmarkerRef  Auto

ObjectReference Property MPM_MQ_Lamp  Auto  

Scene Property MPM_MQ_LunaHintScene  Auto  

Actor Property MPM_MQ_JodanyaRef  Auto  

ObjectReference Property MPM_MQ_LibraryDoorOutside  Auto  

ObjectReference Property MPM_MQ_JodanyaDoorMarker  Auto  

Cell Property MPM_MQ_LibraryCell  Auto  

Scene Property MPM_MQ_DoorScene  Auto

Actor Property NelacarREF  Auto  

ObjectReference Property WinterholdNelacarRoomMarker  Auto  

ObjectReference Property MPM_MQ_IndexDeskRef  Auto  

Book Property MPM_MQ_IndexOfLostThings  Auto  

MPM_MQ_WakingScript Property MPM_MQ_Waking  Auto

Quest Property MPM_MQ_Bridge  Auto
