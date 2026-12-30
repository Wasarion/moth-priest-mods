Scriptname MPM_MQ_CasingScript extends ObjectReference
{The Dwarven casing on the plinth in Kagr-Bthar's deepest room (The Last Dusk, piece H6, stages 95 and
97), on the placed casing itself. First the moth, then the water: it opens, and stage 97 gives the player
the Scroll and the casing. Any other order turns the dials back. The eye locks the casing for five seconds
and a voice whispers; the first time, MPM_MQ_EyeTurned_Bool becomes 1, for the endings.
Touching the casing or a dial sets stage 95 if the Centurion still lives (calmed, or passed unseen).
The lock always ends: by its own timer, and looked at again when the room loads.
Vanilla only (no SKSE).}

Quest Property MPM_MQ_Quest Auto
{The Main Quest.}

GlobalVariable Property MPM_MQ_EyeTurned_Bool Auto
{1 once the player has ever turned the eye. Endings B and C ask for it.}

Message Property MPM_MQ_DialsBackMessage Auto
{"The dials turn back with a click."}

Message Property MPM_MQ_CasingLocksMessage Auto
{"The casing locks."}

Scene Property MPM_MQ_EyeScene Auto
{The whisper: "Come closer. Bask in my presence."}

ReferenceAlias Property EyeVoice Auto
{Who whispers, for the scene (alias of MPM_MQ_KagrBthar).}

ObjectReference Property MPM_MQ_EyeVoiceRef Auto
{The marker above the casing that whispers, as in MPM_MQ_WhisperScene.}

Sound Property ClickSound Auto
{A dial turns.}

Sound Property LockSound Auto
{The casing locks.}

Sound Property OpenSound Auto
{The casing opens.}

Float Property LockSeconds = 5.0 Auto
{How long the eye locks the casing.}

Int Property TouchStage = 95 Auto
Int Property OpenStage = 97 Auto

; How far the player is: 0 nothing, 1 the moth is turned.
Int iStep = 0
Bool bLocked = False
Bool bOpened = False
; A dial is being handled: a second one in the meantime does nothing.
Bool bBusy = False


Event OnActivate(ObjectReference akActionRef)
	If akActionRef == Game.GetPlayer()
		Touched()
	EndIf
EndEvent


; The room loads again: a lock can't last because its timer was lost.
Event OnLoad()
	bBusy = False
	If bLocked
		RegisterForSingleUpdate(LockSeconds)
	EndIf
EndEvent


; The dials call this. 1 moth, 2 water, 3 eye.
Function DialTurned(Int dial)
	If bOpened || bLocked || bBusy
		Return
	EndIf
	bBusy = True
	Touched()
	If dial == 3
		LockUp()
	ElseIf dial == 1 && iStep == 0
		iStep = 1
		PlaySound(ClickSound)
	ElseIf dial == 2 && iStep == 1
		Open()
	Else
		iStep = 0
		PlaySound(ClickSound)
		MPM_MQ_DialsBackMessage.Show()
	EndIf
	bBusy = False
EndFunction


; Stage 95, if the Centurion didn't set it.
Function Touched()
	If !MPM_MQ_Quest.GetStageDone(TouchStage)
		MPM_MQ_Quest.SetStage(TouchStage)
	EndIf
EndFunction


Function Open()
	bOpened = True
	PlaySound(OpenSound)
	MPM_MQ_Quest.SetStage(OpenStage)
EndFunction


; Stage 97 calls this (through MPM_MQ_ScrollQuestScript): the player has both things, the plinth is
; empty. The dials follow the casing: it is their enable parent.
Function Empty()
	bOpened = True
	Disable()
EndFunction


Function LockUp()
	iStep = 0
	bLocked = True
	RegisterForSingleUpdate(LockSeconds)
	PlaySound(LockSound)
	MPM_MQ_CasingLocksMessage.Show()
	If MPM_MQ_EyeTurned_Bool.GetValueInt() == 0
		MPM_MQ_EyeTurned_Bool.SetValueInt(1)
	EndIf
	If !MPM_MQ_EyeScene.IsPlaying()
		EyeVoice.ForceRefTo(MPM_MQ_EyeVoiceRef)
		MPM_MQ_EyeScene.Start()
	EndIf
EndFunction


; The lock ends.
Event OnUpdate()
	bLocked = False
EndEvent


Function PlaySound(Sound akSound)
	If akSound
		akSound.Play(Self)
	EndIf
EndFunction
