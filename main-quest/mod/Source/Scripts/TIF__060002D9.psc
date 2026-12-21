;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
;NEXT FRAGMENT INDEX 1
Scriptname TIF__060002D9 Extends TopicInfo Hidden

;BEGIN FRAGMENT Fragment_0
Function Fragment_0(ObjectReference akSpeakerRef)
Actor akSpeaker = akSpeakerRef as Actor
;BEGIN CODE
If !GetOwningQuest().GetStageDone(82)
  GetOwningQuest().SetStage(82)
EndIf
; Calixto is gone: the Argonians have the lexicon, and the teller gives it (G3)
((GetOwningQuest() as QF_MPM_MQ_Quest_00000D65).Alias_Lexicon as MPM_MQ_LexiconAliasScript).Give()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
