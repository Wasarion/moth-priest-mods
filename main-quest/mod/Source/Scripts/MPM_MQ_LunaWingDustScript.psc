Scriptname MPM_MQ_LunaWingDustScript extends ReferenceAlias
{Luna's Wing Dust in the fight at her house (The Last Dusk, piece C6, stage 52).
She comes out once (MPM_MQ_WingDustScene), throws a cloud of moth dust at the nearest hired
sword, and goes back in. She does not fight otherwise. The scene's middle phase calls
ThrowWingDust. Luna doesn't learn the spell: it is cast from her (the full spell pack is t25).
A script of its own next to MPM_MQ_LunaAliasScript, so that script stays as test saves know it.
Vanilla only (no SKSE).}

SPELL Property MPM_MQ_WingDust Auto
{Wing Dust: calms those it touches for a few seconds.}

ReferenceAlias Property CultSword1 Auto
ReferenceAlias Property CultSword2 Auto
ReferenceAlias Property CultSword3 Auto
ReferenceAlias Property Ulpius Auto
{If no sword is left standing, she throws it at Brother Ulpius.}


Function ThrowWingDust()
	Actor luna = GetActorReference()
	Actor target = Nearest(luna, None, CultSword1)
	target = Nearest(luna, target, CultSword2)
	target = Nearest(luna, target, CultSword3)
	If !target
		target = Nearest(luna, None, Ulpius)
	EndIf
	If target
		MPM_MQ_WingDust.Cast(luna, target)
	EndIf
EndFunction

; The closer of best and the alias's actor, if that actor is alive and there.
Actor Function Nearest(Actor luna, Actor best, ReferenceAlias candidate)
	Actor other = candidate.GetActorReference()
	If !other || other.IsDead() || other.IsDisabled()
		Return best
	EndIf
	If !best || luna.GetDistance(other) < luna.GetDistance(best)
		Return other
	EndIf
	Return best
EndFunction
