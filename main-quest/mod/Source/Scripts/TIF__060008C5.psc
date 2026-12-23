;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
;NEXT FRAGMENT INDEX 1
Scriptname TIF__060008C5 Extends TopicInfo Hidden

;BEGIN FRAGMENT Fragment_0
Function Fragment_0(ObjectReference akSpeakerRef)
Actor akSpeaker = akSpeakerRef as Actor
;BEGIN CODE
If !MPM_MQ_EndingB.IsRunning()
	MPM_MQ_EndingB.Start()
EndIf
MPM_MQ_EndingB.Begin(False)
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment

MPM_MQ_EndingBScript Property MPM_MQ_EndingB Auto
