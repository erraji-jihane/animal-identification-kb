# D4 – Cartoon Character Role Domain

## 1. Domain question

**What role does a cartoon character play in its show?**

## 2. Characters and shows

| Character | Show | Short description | Final role |
|---|---|---|---|
| spider-man | Spider-Man: The Animated Series (Marvel) | A masked hero who keeps his identity secret and stops criminals | main-hero |
| toothless | How to Train Your Dragon | Hiccup's loyal dragon, who fights by his side and protects him | sidekick |
| tom | Tom and Jerry | A cat who keeps chasing Jerry and setting traps for him, and never catches him | villain |
| pink-panther | The Pink Panther | A pink panther who plays clever pranks on people and never gets caught | trickster |
| angelo | Angelo Rules | A kid who always comes up with clever plans; we give too few facts to name his role | none (incomplete, stops at is-clever) |

## 3. Basic observations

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
| is-mean | Wants to hurt or bully others | tom |
| never-catches-his-target | Never manages to catch who he chases | tom |
| wants-to-eat-jerry | His goal is to eat Jerry | tom |
| plays-pranks | Plays tricks on others | pink-panther |
| outsmarts-others | Beats others by being smarter | pink-panther |
| never-gets-caught | Always gets away in the end | pink-panther |
| is-pink | His colour is pink | pink-panther |
| annoys-others-on-purpose | Bothers people on purpose | pink-panther |
| makes-clever-plans | Comes up with smart plans to get what he wants | angelo |
| outsmarts-adults | Beats the adults around him by being smarter | angelo |

## 4. In-between conclusions

| In-between conclusion | Meaning | Concluded by |
|---|---|---|
| is-fighter | Strong and fights the bad guys | R1, R2 |
| is-loyal | Stays faithful to someone | R3, R4 |
| is-clever | Smart and good at tricking others | R5, R6, R7, R8 |
| is-annoying | Bothers others | R9 |
| is-hunter | Hunts down another character | R10 |
| is-hero | On the good side | R11, R12 |
| is-bad | On the bad side | R13, R14 |

## 5. Final answers

| Final answer | Meaning | Concluded by |
|---|---|---|
| main-hero | The star hero of the show | R15 |
| sidekick | The hero's loyal partner | R16 |
| villain | The main bad guy | R17 |
| trickster | The clever prankster who always gets away | R18 |

## 6. Rules

**Trait Identification (R1–R10).** These rules work out a character's traits from what we can see.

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

**Side Identification (R11–R14).** These rules decide whether a character is on the good side or the bad side.

- R11: IF ?x is a fighter AND ?x protects people THEN ?x is a hero
- R12: IF ?x is loyal AND ?x protects people THEN ?x is a hero
- R13: IF ?x is mean THEN ?x is bad
- R14: IF ?x wants to eat Jerry THEN ?x is bad

**Role Identification (R15–R18).** These rules combine traits to find the character's final role.

- R15: IF ?x is a hero AND ?x is a fighter AND ?x wears a mask AND ?x keeps his identity secret THEN ?x is the main hero
- R16: IF ?x is a hero AND ?x is loyal AND ?x follows a partner THEN ?x is a sidekick
- R17: IF ?x is bad AND ?x is a hunter THEN ?x is a villain
- R18: IF ?x is clever AND ?x is annoying AND ?x never gets caught THEN ?x is a trickster

## 7. Multistep reasoning (chains)

| Character | Path | Result |
|---|---|---|
| spider-man | has-super-strength → is-fighter (R1) → + protects-people → is-hero (R11) → + wears-mask + keeps-identity-secret → main-hero (R15) | main-hero |
| toothless | follows-a-partner → is-loyal (R3) → + protects-people → is-hero (R12) → sidekick (R16) | sidekick |
| tom | is-mean → is-bad (R13); chases-others + sets-traps → is-hunter (R10) → villain (R17) | villain |
| pink-panther | outsmarts-others → is-clever (R5); annoys-others-on-purpose → is-annoying (R9) → + never-gets-caught → trickster (R18) | trickster |
| angelo | makes-clever-plans → is-clever (R7) → not annoying, no never-gets-caught → stops | is-clever only |

Conclusions reached in more than one way:

- spider-man is-fighter: R1 and R2
- toothless is-loyal: R3 and R4
- toothless is-hero: R11 and R12
- tom is-bad: R13 and R14
- pink-panther is-clever: R5 and R6
- angelo is-clever: R7 and R8

Facts that no rule uses: is-a-dragon, cant-fly-alone, never-catches-his-target, is-pink.

## 8. Facts

```
;; main hero
(wears-mask spider-man) (protects-people spider-man) (fights-crime spider-man)
(has-super-strength spider-man) (keeps-identity-secret spider-man)
;; sidekick
(is-a-dragon toothless) (follows-a-partner toothless) (protects-people toothless)
(acts-like-a-pet toothless) (cant-fly-alone toothless) (fights-crime toothless)
;; villain
(chases-others tom) (sets-traps tom) (is-mean tom)
(never-catches-his-target tom) (wants-to-eat-jerry tom)
;; trickster
(plays-pranks pink-panther) (outsmarts-others pink-panther) (never-gets-caught pink-panther)
(is-pink pink-panther) (annoys-others-on-purpose pink-panther)
;; not enough facts to name the role (stops at is-clever)
(makes-clever-plans angelo) (outsmarts-adults angelo)
```
