;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
;NEXT FRAGMENT INDEX 1
Scriptname TIF__0600087A Extends TopicInfo Hidden

;BEGIN FRAGMENT Fragment_0
Function Fragment_0(ObjectReference akSpeakerRef)
Actor akSpeaker = akSpeakerRef as Actor
;BEGIN CODE
If !MPM_MQ_EndingC.IsRunning()
	MPM_MQ_EndingC.Start()
EndIf
MPM_MQ_EndingC.Begin()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment

MPM_MQ_EndingCScript Property MPM_MQ_EndingC Auto
