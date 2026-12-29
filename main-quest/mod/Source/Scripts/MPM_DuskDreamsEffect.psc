Scriptname MPM_DuskDreamsEffect extends ActiveMagicEffect
{Dusk Dreams (Duskwing Moth Wing): faint whispers and one whispered line while the dream lasts.
The dream visual itself is the effect's image space modifier.}

Sound Property Whispers Auto
{Looping whispers, played on the player while the effect lasts.}

int whisperID = 0

Event OnEffectStart(Actor akTarget, Actor akCaster)
	if akTarget != Game.GetPlayer()
		return
	endif
	whisperID = Whispers.Play(akTarget)
	int i = Utility.RandomInt(0, 3)
	if i == 0
		Debug.Notification("...the moth does not fear the flame...")
	elseif i == 1
		Debug.Notification("...the eye in the dark...")
	elseif i == 2
		Debug.Notification("...wait for the Last Dusk...")
	else
		Debug.Notification("...wings in the dusk, whispers in your sleep...")
	endif
EndEvent

Event OnEffectFinish(Actor akTarget, Actor akCaster)
	if whisperID
		Sound.StopInstance(whisperID)
		whisperID = 0
	endif
EndEvent
