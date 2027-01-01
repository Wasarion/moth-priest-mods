Scriptname MPM_MQ_MoraScript extends Quest
{Hermaeus Mora in the Hall of Pinned Moths (The Last Dusk, piece F5, stage 73).
As the player reaches the platform, his eyes and tentacles appear. He waits until the whispering cases
are quiet, says his first line (MPM_MQ_MoraScene), and the talk opens. A player who leaves the talk
can open it again at his eyes. After his last line the black book shows his offer (Offer);
the answer to it sets the Main Quest's stage 73, and he fades.
A player who leaves the Hall in the middle meets him again on the next visit.
I1: from stage 100 (the player has the Scroll) until an ending begins he comes again. He says nothing first:
the player speaks (MPM_MQ_MoraGiveOpen or MPM_MQ_MoraGiveSealed), and the ending's script calls Leave().
Built like Dragonborn's The Gardener of Men (DLC2MQ05, DLC2MQ05Script). He has no body: a talking
activator speaks, and an invisible box in front of him passes the player's click on to it.
This quest's own stages: 10 his first line is heard, 20 he has made his offer.
Vanilla only (no SKSE).}

Quest Property MPM_MQ_Quest Auto
{The Main Quest.}

Location Property MPM_MQ_PinnedHallLocation Auto
{The Hall's own location.}

DLC2MQ05HermaeusMoraFXScript Property MPM_MQ_MoraTriggerRef Auto
{His eyes and tentacles: the game's own script for them, on our trigger box.}

ObjectReference Property MPM_MQ_MoraRef Auto
{The talking activator: his voice.}

ObjectReference Property MPM_MQ_MoraTalkRef Auto
{The invisible box to talk to.}

Scene Property MPM_MQ_MoraScene Auto
{His first line.}

Scene Property MPM_MQ_WhisperScene1 Auto
Scene Property MPM_MQ_WhisperScene2 Auto
Scene Property MPM_MQ_WhisperScene3 Auto
Scene Property MPM_MQ_WhisperScene4 Auto
Scene Property MPM_MQ_WhisperScene5 Auto

Int Property HallStage = 72 Auto
{The player is in the Hall.}

Int Property DealStage = 73 Auto
{The talk is over.}

Int Property Faces = 7 Auto
{How many pieces his face has.}

Float Property LongestWait = 45.0 Auto
{Seconds he waits for the whispers at most.}

Float Property TalkDistance = 1300.0 Auto
{The talk opens by itself only if the player is this near.}

; PlayerCame is at work.
Bool bBusy = False
; The player came to the platform again in the meantime.
Bool bAgain = False
; He is there.
Bool bShown = False
; The talk has opened by itself on this visit.
Bool bTalked = False
; His offer is being shown.
Bool bOffering = False


; The trigger box calls this: the player steps onto the platform.
Function PlayerCame()
	If !MPM_MQ_Quest.GetStageDone(HallStage) || (MPM_MQ_Quest.GetStageDone(DealStage) && !WaitsForScroll())
		Return
	EndIf
	If bBusy
		bAgain = True
		Return
	EndIf
	If bShown
		; The player walked away from his first line and is back.
		PutRight()
		OpenTalk()
		Return
	EndIf
	bBusy = True

	bShown = True
	bTalked = False
	MPM_MQ_MoraTriggerRef.ChangeState(True, Faces)
	MPM_MQ_MoraRef.Enable()
	WaitForQuiet()
	If InHall() && !GetStageDone(10)
		If PlayToEnd(MPM_MQ_MoraScene)
			SetStage(10)
		EndIf
	EndIf
	If InHall() && bShown
		MPM_MQ_MoraTalkRef.Enable()
		OpenTalk()
	Else
		Vanish()
	EndIf

	bBusy = False
	If bAgain
		bAgain = False
		PlayerCame()
	EndIf
EndFunction


; Opens the talk by itself, as in The Gardener of Men, once on each visit.
Function OpenTalk()
	Actor player = Game.GetPlayer()
	If !bTalked && player.GetDistance(MPM_MQ_MoraRef) < TalkDistance && !player.IsInCombat()
		bTalked = True
		MPM_MQ_MoraRef.Activate(player)
	EndIf
EndFunction


; I1: the player holds the Scroll and hasn't begun an ending. The stage numbers stand here, not in
; properties: a save keeps the properties this script had when the quest began.
Bool Function WaitsForScroll()
	Return MPM_MQ_Quest.GetStageDone(100) && !MPM_MQ_Quest.GetStageDone(110) && !MPM_MQ_Quest.GetStageDone(115) && !MPM_MQ_Quest.GetStageDone(130)
EndFunction


; A game is loaded (MPM_MQ_PlayerChoiceScript calls this), or the player comes back to him. The game has a fault
; with new rooms in light plugins: what a script switched on or off there isn't undone when an older save is
; loaded in the same session. So he would be missing in a save made in front of him.
Function PutRight()
	If bBusy || !InHall()
		Return
	EndIf
	If bShown && MPM_MQ_MoraRef.IsDisabled()
		MPM_MQ_MoraTriggerRef.ChangeState(True, Faces)
		MPM_MQ_MoraRef.Enable()
		MPM_MQ_MoraTalkRef.Enable()
	ElseIf !bShown && !MPM_MQ_MoraRef.IsDisabled()
		Vanish()
	EndIf
EndFunction


; The trigger box calls this: the Hall is left behind.
Function PlayerLeft()
	If !bShown
		Return
	EndIf
	If bBusy
		; PlayerCame tidies up when it is done.
		bShown = False
	Else
		Vanish()
	EndIf
EndFunction


; The end of his last line calls this. The game has few lines in his voice that we can use, so his offer stands
; in the black book: a message box, as if the book opened. Found by form ID, because a save keeps the properties
; this script had when the quest began.
Function Offer()
	If bOffering || MPM_MQ_Quest.GetStageDone(DealStage)
		Return
	EndIf
	bOffering = True
	SetStage(20)
	; So the talk can't be opened again in the meantime.
	MPM_MQ_MoraTalkRef.Disable()
	; Until the talk's menu is closed.
	Utility.Wait(0.5)
	Message offer = Game.GetFormFromFile(0x00000F79, "Moth Priest - The Last Dusk.esp") as Message
	If offer.Show() == 1
		(Game.GetFormFromFile(0x00000F7A, "Moth Priest - The Last Dusk.esp") as Message).Show()
	EndIf
	TalkOver()
	bOffering = False
EndFunction


; Both answers to the offer lead here.
Function TalkOver()
	MPM_MQ_Quest.SetStage(DealStage)
	Vanish()
EndFunction


; I2 and I3: the ending's script calls this after his last line.
Function Leave()
	Vanish()
EndFunction


Function Vanish()
	bShown = False
	MPM_MQ_MoraTalkRef.Disable()
	MPM_MQ_MoraRef.Disable()
	MPM_MQ_MoraTriggerRef.ChangeState(False)
EndFunction


; Waits until no case whispers. Between two whispers there is a short silence, so it looks twice.
Function WaitForQuiet()
	Float waited = 0.0
	Int quiet = 0
	While quiet < 2 && waited < LongestWait && InHall()
		If CaseWhispers()
			quiet = 0
		Else
			quiet += 1
		EndIf
		Utility.Wait(1.5)
		waited += 1.5
	EndWhile
EndFunction


Bool Function CaseWhispers()
	Return MPM_MQ_WhisperScene1.IsPlaying() || MPM_MQ_WhisperScene2.IsPlaying() || MPM_MQ_WhisperScene3.IsPlaying() || MPM_MQ_WhisperScene4.IsPlaying() || MPM_MQ_WhisperScene5.IsPlaying()
EndFunction


; Plays a scene. Stops it, and returns False, if the player leaves the Hall.
Bool Function PlayToEnd(Scene akScene)
	akScene.Start()
	Float waited = 0.0
	While !akScene.IsPlaying() && waited < 3.0
		Utility.Wait(0.1)
		waited += 0.1
	EndWhile
	If !akScene.IsPlaying()
		Return False
	EndIf
	While akScene.IsPlaying()
		If !InHall()
			akScene.Stop()
			Return False
		EndIf
		Utility.Wait(0.25)
	EndWhile
	Return InHall()
EndFunction


Bool Function InHall()
	Return Game.GetPlayer().IsInLocation(MPM_MQ_PinnedHallLocation)
EndFunction
