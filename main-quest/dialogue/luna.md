# Quest: MPM_MQ_Quest

DRAFT (6 Dec 2026, plan step 11): Luna's first lines (the book and eyes topics were drafts, taken out of the plugin on 9 Dec 2026, plan t44 C0), from the stages doc (stage 30 to 40: the
player finds her in Morthal and gives her the book). Solvig's greeting at stage 30 was added in plan t42
piece B2 (7 Dec 2026), and Aurelian Sevo's (the story's own line) in plan t44 piece C2 (9 Dec 2026); their voices are the game's own (in the table) until the voices are decided. The words are for Wasarion to change; the
story's own quest.md wins when it's written.

| Speaker | Editor ID | Voice type |
|---|---|---|
| Luna | MPM_MQ_Luna | FemaleYoungEager |
| Solvig | MPM_MQ_Solvig | FemaleCommoner |
| Aurelian | MPM_MQ_Aurelian | MaleEvenToned |

## MPM_MQ_LunaHellos (greeting)

Luna: Is someone there? You walk like you've come a long way. (head turned toward the sound, not the player)
when: stage 30

Luna: It's you! I know your step by now.
when: stage >= 40, stage < 58

Solvig: You came! She said you would. She goes to the mill when the saw stops, every evening since her father died. Come and have supper afterwards.
when: stage done 30, stage < 32

Aurelian: Aurelian Sevo, Moth Priest of the Cult. The Glade is open to visitors, though I would rather it were not. What do you want?

## MPM_MQ_LunaSafe
> Player: Is it safe for you, out here alone?

Luna: Nothing in Morthal is safe. That's why I've learned every step of it. (a small smile)
when: stage >= 40, stage < 58, global MPM_MQ_ActiveCompanion = 0
