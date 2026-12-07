# Quest: MPM_MQ_Quest

DRAFT (6 Dec 2026, plan step 11): Luna's first lines, from the stages doc (stage 30 to 40: the
player finds her in Morthal and gives her the book). Solvig's greeting at stage 30 was added in plan t42
piece B2 (7 Dec 2026); her voice is the game's FemaleCommoner until the voices are decided. The words are for Wasarion to change; the
story's own quest.md wins when it's written.

| Speaker | Editor ID | Voice type |
|---|---|---|
| Luna | MPM_MQ_Luna | FemaleYoungEager |
| Solvig | MPM_MQ_Solvig | FemaleCommoner |

## MPM_MQ_LunaHellos (greeting)

Luna: Someone's there. You walk like you've come a long way. (head turned toward the sound, not the player)
when: stage 30

Luna: You came back. I know your step now.
when: stage >= 40

Solvig: You came. She said you would. She'll be at the mill when the saw stops. Every evening, since her father. Supper after, if she lets you go.
when: stage done 30, stage < 32

## MPM_MQ_LunaBook
> Player: I read a book called What the Lamp Saw.

Luna: What the Lamp Saw? Grandmother had a book by that name. Mother burned it. (very still)
Luna: Put it in my hands. The binding is warm, like it's been near a candle all night.
Luna: I can't read it. But I know what's in it. I've dreamed it every night since the marsh. (whispered)
when: stage 30
then: stage 40

## MPM_MQ_LunaEyes
> Player: What happened to your eyes?

Luna: The marsh took them. I was nine, and I followed a light out over the water.
Luna: Mother says it was a will-o'-the-wisp. I know it was a moth.
when: stage >= 40

## MPM_MQ_LunaSafe
> Player: Is it safe for you, out here alone?

Luna: Nothing in Morthal is safe. That's why I know every step of it. (a small smile)
when: stage >= 40, global MPM_MQ_ActiveCompanion = 0
