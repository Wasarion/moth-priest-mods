;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
;NEXT FRAGMENT INDEX 2
Scriptname SF_MPM_MQ_WingDustScene_050000E4 Extends Scene Hidden

;BEGIN FRAGMENT Fragment_0
Function Fragment_0(ReferenceAlias akAlias)
;BEGIN CODE
(GetOwningQuest().GetAlias(0) as MPM_MQ_LunaWingDustScript).ThrowWingDust()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
