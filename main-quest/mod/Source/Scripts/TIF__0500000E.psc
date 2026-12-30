;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
;NEXT FRAGMENT INDEX 1
Scriptname TIF__0500000E Extends TopicInfo Hidden

;BEGIN FRAGMENT Fragment_0
Function Fragment_0(ObjectReference akSpeakerRef)
Actor akSpeaker = akSpeakerRef as Actor
;BEGIN CODE
If Game.GetPlayer().GetItemCount(MPM_MQ_SolvigNote) == 0
	Game.GetPlayer().AddItem(MPM_MQ_SolvigNote)
EndIf
GetOwningQuest().SetStage(25)
GetOwningQuest().SetStage(26)
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment

Book Property MPM_MQ_SolvigNote Auto
