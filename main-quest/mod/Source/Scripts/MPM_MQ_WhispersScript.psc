Scriptname MPM_MQ_WhispersScript extends Quest
{The whispering cases in the Hall of Pinned Moths (The Last Dusk, piece F4).
Five cases whisper as the player walks past, each once. The trigger boxes (MPM_MQ_WhisperTriggerScript)
say which case was passed. A case waits until the one before it is done, so two whispers never overlap,
however fast the player runs, and none is missed.
A whisper comes from its case. The game shows no subtitle for a voice more than about 1200 units away,
so a whisper the player has already left far behind comes from a marker by the player instead.
A whisper that has been heard is a stage of this quest: 10, 20, 30, 40, 50.
If the player leaves the Hall in the middle, the whisper stops. What was not heard to its end waits for
the next visit.
Vanilla only (no SKSE).}

Scene[] Property Whispers Auto
{The five scenes, in the order the player meets the cases.}

Location Property MPM_MQ_PinnedHallLocation Auto
{The Hall's own location.}

Float Property Pause = 0.7 Auto
{Seconds of silence between two whispers.}

Static Property XMarkerHeading Auto
{The vanilla marker. Speaks for a case that is too far away.}

Float Property TooFar = 900.0 Auto
{From this distance the whisper comes from a marker by the player, and not from the case.}

; Which cases the player has passed and not yet heard.
Bool[] bWaiting
; A whisper is being played, or about to be.
Bool bWhispering = False


; A trigger box calls this. CaseNumber is 1 to 5, counted from the Hall's closed end.
Function CasePassed(Int CaseNumber)
	If !bWaiting
		bWaiting = New Bool[5]
	EndIf
	If GetStageDone(CaseNumber * 10)
		Return
	EndIf
	bWaiting[CaseNumber - 1] = True
	If bWhispering
		Return
	EndIf

	bWhispering = True
	Int next = NextWaiting()
	While next >= 0
		bWaiting[next] = False
		If Whisper(next)
			SetStage((next + 1) * 10)
			Utility.Wait(Pause)
		EndIf
		If !InHall()
			bWaiting = New Bool[5]
		EndIf
		next = NextWaiting()
	EndWhile
	bWhispering = False
EndFunction


; The first case that waits, or -1.
Int Function NextWaiting()
	Int i = 0
	While i < bWaiting.Length
		If bWaiting[i]
			Return i
		EndIf
		i += 1
	EndWhile
	Return -1
EndFunction


; Plays one whisper, from its case, or from by the player when the case is far behind.
; True if the player was there to the end.
Bool Function Whisper(Int Which)
	; The quest's aliases 0 to 4 are the five cases, in the same order as the scenes.
	ReferenceAlias speaker = GetAlias(Which) as ReferenceAlias
	ObjectReference glassCase = speaker.GetReference()
	ObjectReference marker
	If Game.GetPlayer().GetDistance(glassCase) > TooFar
		marker = Game.GetPlayer().PlaceAtMe(XMarkerHeading)
		speaker.ForceRefTo(marker)
	EndIf

	Bool heard = PlayToEnd(Whispers[Which])

	If marker
		speaker.ForceRefTo(glassCase)
		marker.Delete()
	EndIf
	Return heard
EndFunction


; Plays a scene. Stops it, and returns False, if the player leaves the Hall.
Bool Function PlayToEnd(Scene akWhisper)
	akWhisper.Start()
	Float waited = 0.0
	While !akWhisper.IsPlaying() && waited < 3.0
		Utility.Wait(0.1)
		waited += 0.1
	EndWhile
	If !akWhisper.IsPlaying()
		Return False
	EndIf
	While akWhisper.IsPlaying()
		If !InHall()
			akWhisper.Stop()
			Return False
		EndIf
		Utility.Wait(0.25)
	EndWhile
	Return InHall()
EndFunction


Bool Function InHall()
	Return Game.GetPlayer().IsInLocation(MPM_MQ_PinnedHallLocation)
EndFunction
