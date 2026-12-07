;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
;NEXT FRAGMENT INDEX 7
Scriptname QF_MPM_MQ_Quest_00000D65 Extends Quest Hidden

;BEGIN ALIAS PROPERTY Luna
;ALIAS PROPERTY TYPE ReferenceAlias
ReferenceAlias Property Alias_Luna Auto
;END ALIAS PROPERTY

;BEGIN FRAGMENT Fragment_0
Function Fragment_0()
;BEGIN CODE
SetObjectiveDisplayed(10)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_1
Function Fragment_1()
;BEGIN CODE
If IsObjectiveDisplayed(10)
  SetObjectiveCompleted(10)
EndIf
SetObjectiveDisplayed(20)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_3
Function Fragment_3()
;BEGIN CODE
If IsObjectiveDisplayed(10)
  SetObjectiveCompleted(10)
EndIf
If IsObjectiveDisplayed(20)
  SetObjectiveCompleted(20)
EndIf
If IsObjectiveDisplayed(25)
  SetObjectiveCompleted(25)
EndIf
SetObjectiveDisplayed(27)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_4
Function Fragment_4()
;BEGIN CODE
If IsObjectiveDisplayed(10)
  SetObjectiveCompleted(10)
EndIf
If IsObjectiveDisplayed(20)
  SetObjectiveCompleted(20)
EndIf
If IsObjectiveDisplayed(25)
  SetObjectiveCompleted(25)
EndIf
If IsObjectiveDisplayed(27)
  SetObjectiveCompleted(27)
EndIf
SetObjectiveDisplayed(30)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_6
Function Fragment_6()
;BEGIN CODE
CompleteAllObjectives()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_2
Function Fragment_2()
;BEGIN CODE
If IsObjectiveDisplayed(10)
  SetObjectiveCompleted(10)
EndIf
If IsObjectiveDisplayed(20)
  SetObjectiveCompleted(20)
EndIf
SetObjectiveDisplayed(25)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_5
Function Fragment_5()
;BEGIN CODE
If IsObjectiveDisplayed(10)
  SetObjectiveCompleted(10)
EndIf
If IsObjectiveDisplayed(20)
  SetObjectiveCompleted(20)
EndIf
If IsObjectiveDisplayed(25)
  SetObjectiveCompleted(25)
EndIf
If IsObjectiveDisplayed(27)
  SetObjectiveCompleted(27)
EndIf
If IsObjectiveDisplayed(30)
  SetObjectiveCompleted(30)
EndIf
SetObjectiveDisplayed(40)
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
