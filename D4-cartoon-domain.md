# D4 – Cartoon Character Role Domain

## 1. Domain question

**What role does a cartoon character play in its show?**

We have two kinds of cartoons. The first five (Spider-Man, Toothless, Tom, Pink Panther, Angelo) have a more specific role, like main hero or trickster. The others (Snow White, The Little Mermaid, Tangled, Frozen, Barbie) are simpler: each one has a hero and a villain.

## 2. Characters and shows

| Character | Show | Short description | Final role |
|---|---|---|---|
| spider-man | Spider-Man: The Animated Series | A masked hero who keeps his identity secret and stops criminals | main-hero |
| toothless | How to Train Your Dragon | Hiccup's loyal dragon, who fights by his side and protects him | sidekick |
| tom | Tom and Jerry | A cat who keeps chasing Jerry and setting traps for him, and never catches him | villain |
| pink-panther | The Pink Panther | A pink panther who plays clever pranks and never gets caught | trickster |
| angelo | Angelo Rules | A kid who always comes up with clever plans. We give too few facts to name his role | none (stops at is-clever) |
| snow-white | Snow White | A princess who is kind to the people around her | is-hero |
| evil-queen | Snow White | A queen who is jealous and mean to Snow White | villain |
| ariel | The Little Mermaid | A mermaid princess who is kind to others | is-hero |
| ursula | The Little Mermaid | A sea witch who is mean and wants to get what she wants at any cost | villain |
| raiponce | Tangled | A princess with long hair who gives something up for others | is-hero |
| mother-gothel | Tangled | The woman who keeps Raiponce locked up to use the magic in her hair and stay young | villain |
| elsa | Frozen | A queen with ice powers who isolates herself to keep others safe | is-hero |
| hans | Frozen | A prince who is mean and obsessed with getting the throne | villain |
| blair-willows | Barbie: Princess Charm School | A girl who wins a place at the Princess Charm School | is-hero |
| dame-devin | Barbie: Princess Charm School | A teacher who is mean and wants her daughter to become princess | villain |

## 3. Basic observations

These are the facts we write ourselves in the facts block. No rule concludes them.

| Observation | Meaning | Seen in |
|---|---|---|
| wears-mask | Hides his face behind a mask | spider-man |
| protects-people | Keeps others safe | spider-man, toothless |
| fights-crime | Fights the bad guys | spider-man, toothless |
| has-super-strength | Much stronger than a normal person | spider-man |
| keeps-identity-secret | Nobody knows who he really is | spider-man |
| is-a-dragon | Is a dragon | toothless |
| follows-a-partner | Always sticks with one main character | toothless |
| acts-like-a-pet | Playful, behaves like a pet | toothless |
| cant-fly-alone | Needs his rider to fly | toothless |
| chases-others | Keeps running after another character | tom |
| sets-traps | Builds traps to catch someone | tom |
| is-mean | Wants to hurt or bully others | tom, evil-queen, ursula, mother-gothel, hans, dame-devin |
| never-catches-his-target | Never manages to catch who he chases | tom |
| wants-to-eat-others | His goal is to eat someone | tom |
| plays-pranks | Plays tricks on others | pink-panther |
| outsmarts-others | Beats others by being smarter | pink-panther |
| never-gets-caught | Always gets away in the end | pink-panther |
| is-pink | His colour is pink | pink-panther |
| annoys-others-on-purpose | Bothers people on purpose | pink-panther |
| makes-clever-plans | Comes up with smart plans to get what he wants | angelo |
| outsmarts-adults | Beats the adults around him by being smarter | angelo |
| cares-for-others | Looks after others, is kind | snow-white, ariel, blair-willows |
| sacrifices-for-others | Gives something up for someone else | raiponce, elsa |
| envies-others | Is jealous of someone | evil-queen |
| obsessed-with-goal | Will do anything to get what he wants | ursula, hans, dame-devin, mother-gothel |

## 4. In-between conclusions

A rule concludes these, and other rules use them.

| In-between conclusion | Meaning | Concluded by |
|---|---|---|
| is-fighter | Strong and fights the bad guys | R1, R2 |
| is-loyal | Stays faithful to someone | R3, R4 |
| is-clever | Smart and good at tricking others | R5, R6, R7, R8 |
| is-annoying | Bothers others | R9 |
| is-hunter | Hunts down another character | R10 |
| is-hero | On the good side | R11, R12, R21, R22 |
| is-bad | On the bad side | R13, R14 |

## 5. Final answers

| Final answer | Meaning | Concluded by |
|---|---|---|
| main-hero | The star hero of the show | R15 |
| sidekick | The hero's loyal partner | R16 |
| villain | The bad guy | R17, R19, R20 |
| trickster | The clever prankster who always gets away | R18 |

For the second group of heroes the answer is `is-hero`. It is an in-between conclusion for the first five characters and the final answer for the others.

## 6. Rules

**Traits (R1–R10).** These work out a character's traits from what we can see.

- R1: IF ?x has super strength THEN ?x is a fighter
- R2: IF ?x fights crime THEN ?x is a fighter
- R3: IF ?x follows a partner THEN ?x is loyal
- R4: IF ?x acts like a pet THEN ?x is loyal
- R5: IF ?x outsmarts others THEN ?x is clever
- R6: IF ?x plays pranks THEN ?x is clever
- R7: IF ?x makes clever plans THEN ?x is clever
- R8: IF ?x outsmarts adults THEN ?x is clever
- R9: IF ?x annoys others on purpose THEN ?x is annoying
- R10: IF ?x chases others AND ?x sets traps THEN ?x is a hunter

**Good side and bad side (R11–R14).**

- R11: IF ?x is a fighter AND ?x protects people THEN ?x is a hero
- R12: IF ?x is loyal AND ?x protects people THEN ?x is a hero
- R13: IF ?x is mean THEN ?x is bad
- R14: IF ?x wants to eat others THEN ?x is bad

**Final roles (R15–R18).**

- R15: IF ?x is a hero AND ?x is a fighter AND ?x wears a mask AND ?x keeps his identity secret THEN ?x is the main hero
- R16: IF ?x is a hero AND ?x is loyal AND ?x follows a partner THEN ?x is a sidekick
- R17: IF ?x is bad AND ?x is a hunter THEN ?x is a villain
- R18: IF ?x is clever AND ?x is annoying AND ?x never gets caught THEN ?x is a trickster

**More ways to be a villain or a hero (R19–R22).** R15 to R18 only fit the first five characters, so these cover the others.

- R19: IF ?x is bad AND ?x is obsessed with a goal THEN ?x is a villain
- R20: IF ?x is bad AND ?x envies others THEN ?x is a villain
- R21: IF ?x cares for others THEN ?x is a hero
- R22: IF ?x sacrifices for others THEN ?x is a hero

## 7. Multistep reasoning (chains)

| Character | Path | Result |
|---|---|---|
| spider-man | has-super-strength → is-fighter (R1) → + protects-people → is-hero (R11) → + wears-mask + keeps-identity-secret → main-hero (R15) | main-hero |
| toothless | follows-a-partner → is-loyal (R3) → + protects-people → is-hero (R12) → sidekick (R16) | sidekick |
| tom | is-mean → is-bad (R13); chases-others + sets-traps → is-hunter (R10) → villain (R17) | villain |
| pink-panther | outsmarts-others → is-clever (R5); annoys-others-on-purpose → is-annoying (R9) → + never-gets-caught → trickster (R18) | trickster |
| angelo | makes-clever-plans → is-clever (R7) → not annoying, no never-gets-caught → stops | is-clever only |
| evil-queen | is-mean → is-bad (R13) → + envies-others → villain (R20) | villain |
| ursula, hans, dame-devin, mother-gothel | is-mean → is-bad (R13) → + obsessed-with-goal → villain (R19) | villain |
| snow-white, ariel, blair-willows | cares-for-others → is-hero (R21) | is-hero |
| raiponce, elsa | sacrifices-for-others → is-hero (R22) | is-hero |

Conclusions reached in more than one way:

- spider-man is-fighter: R1 and R2
- toothless is-loyal: R3 and R4
- toothless is-hero: R11 and R12
- tom is-bad: R13 and R14
- pink-panther is-clever: R5 and R6
- angelo is-clever: R7 and R8

Facts that no rule uses: is-a-dragon, cant-fly-alone, never-catches-his-target, is-pink.

## 8. Choices we made

- **Tom is the villain.** He is the one who chases and sets traps. Jerry could also fit if he were given the same facts (is-mean, chases-others, sets-traps).
- **Angelo has no role.** This is on purpose. It shows what happens when there are not enough facts.
- **R14 says "wants to eat others".** The first version named Jerry, so it could only ever fit Tom.
- **The other heroes stop at is-hero.** We did not make up extra roles for them.

## 9. Facts

The file is `cartoons.kb`. It has 22 rules and 38 facts.

```
;; spider-man
(wears-mask spider-man) (protects-people spider-man) (fights-crime spider-man)
(has-super-strength spider-man) (keeps-identity-secret spider-man)
;; how to train your dragon
(is-a-dragon toothless) (follows-a-partner toothless) (protects-people toothless)
(acts-like-a-pet toothless) (cant-fly-alone toothless) (fights-crime toothless)
;; tom and jerry
(chases-others tom) (sets-traps tom) (is-mean tom)
(never-catches-his-target tom) (wants-to-eat-others tom)
;; the pink panther
(plays-pranks pink-panther) (outsmarts-others pink-panther) (never-gets-caught pink-panther)
(is-pink pink-panther) (annoys-others-on-purpose pink-panther)
;; snow white
(cares-for-others snow-white)
(is-mean evil-queen) (envies-others evil-queen)
;; the little mermaid
(cares-for-others ariel)
(is-mean ursula) (obsessed-with-goal ursula)
;; tangled
(sacrifices-for-others raiponce)
(is-mean mother-gothel) (obsessed-with-goal mother-gothel)
;; frozen
(sacrifices-for-others elsa)
(is-mean hans) (obsessed-with-goal hans)
;; barbie: princess charm school
(cares-for-others blair-willows)
(is-mean dame-devin) (obsessed-with-goal dame-devin)
;; angelo rules (too few facts)
(makes-clever-plans angelo) (outsmarts-adults angelo)
```