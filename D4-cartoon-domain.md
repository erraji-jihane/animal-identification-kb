# D4 – Cartoon Character Role Domain

## 1. Domain question

**What role does a cartoon character play in its show?**

## 2. Characters and shows (all invented)

| Character | Show | Short description | Final role |
|---|---|---|---|
| muscle-man | Power Pals | The hero's loyal best friend: brave, but not the strongest | sidekick |
| chicken-head | Feather Valley | The main hero's old, wise mentor | mentor |
| dark-lord | Shadow Kingdom | An evil ruler who wants to take over the world | villain |
| the-savior | Sky Guardians | The strongest hero, the one who always saves the day | main-hero |
| hooded-stranger | Shadow Kingdom | A mysterious hooded figure fighting the dark-lord; we don't know enough to tell his exact role | none (incomplete, stops at is-hero) |

## 3. Basic observations

| Observation | Meaning |
|---|---|
| has-big-muscles | Very muscular body |
| is-bald | Has no hair |
| wears-hero-uniform | Wears a superhero uniform |
| is-funny | Jokes around with his friends |
| gets-serious-in-fights | Switches to serious when it matters |
| has-super-strength | Has inhuman strength |
| has-long-beard | Long mustache and facial hair |
| is-old | Elderly |
| is-calm | Never panics, speaks slowly |
| lives-in-temple | His home is a temple |
| has-dark-aura | Gives off a dark, scary presence |
| wears-all-black | Dressed completely in black |
| wears-mask | Hides his face behind a mask |
| wants-to-harm-people | Tries to hurt others |
| loves-sushi | His favourite food is sushi |
| is-loved-by-everyone | Everyone in his world admires him |
| is-strongest | The strongest in his universe |
| fights-crime | Solves the problems and stops the crimes |
| never-lost-a-fight | Undefeated |
| is-selfless | Always puts others first |

## 4. In-between conclusions

| In-between conclusion | Meaning | Concluded by |
|---|---|---|
| is-fighter | Strong and good in a fight | R1, R2, R3 |
| is-wise | Old and full of wisdom | R4, R5 |
| is-feared | Scary to others | R6, R7 |
| is-hero | On the good side | R8, R9, R10 |

## 5. Final answers

| Final answer | Meaning | Concluded by |
|---|---|---|
| main-hero | The star of the show | R11 |
| sidekick | The hero's number two | R12 |
| villain | The main bad guy | R13 |
| mentor | The one who guides the hero | R14 |

## 6. Rules (draft)

**Trait Identification (R1–R7).** These rules work out a character's traits from what we can see.

- R1: IF ?x has super strength THEN ?x is a fighter
- R2: IF ?x is the strongest THEN ?x is a fighter
- R3: IF ?x has big muscles AND ?x gets serious in fights THEN ?x is a fighter
- R4: IF ?x is old AND ?x is calm THEN ?x is wise
- R5: IF ?x has a long beard AND ?x lives in a temple THEN ?x is wise
- R6: IF ?x has a dark aura AND ?x wears a mask THEN ?x is feared
- R7: IF ?x wears all black AND ?x wants to harm people THEN ?x is feared

**Side Identification (R8–R10).** These rules decide whether a character is on the good side.

- R8: IF ?x is selfless AND ?x is a fighter THEN ?x is a hero
- R9: IF ?x wears a hero uniform AND ?x is a fighter THEN ?x is a hero
- R10: IF ?x fights crime THEN ?x is a hero

**Role Identification (R11–R14).** These rules combine traits to find the character's final role.

- R11: IF ?x is a hero AND ?x is a fighter AND ?x is the strongest AND ?x is loved by everyone THEN ?x is the main hero
- R12: IF ?x is a hero AND ?x is a fighter AND ?x is funny THEN ?x is a sidekick
- R13: IF ?x is feared AND ?x wants to harm people THEN ?x is a villain
- R14: IF ?x is wise AND ?x lives in a temple THEN ?x is a mentor

## 7. Multistep reasoning (chains)

| Character | Path | Result |
|---|---|---|
| muscle-man | has-super-strength → is-fighter (R1) → + wears-hero-uniform → is-hero (R9) → + is-funny → sidekick (R12) | sidekick |
| the-savior | is-strongest → is-fighter (R2) → + is-selfless → is-hero (R8) → + is-loved-by-everyone → main-hero (R11) | main-hero |
| dark-lord | has-dark-aura + wears-mask → is-feared (R6) → + wants-to-harm-people → villain (R13) | villain |
| chicken-head | is-old + is-calm → is-wise (R4) → + lives-in-temple → mentor (R14) | mentor |
| hooded-stranger | has-super-strength → is-fighter (R1) → + is-selfless → is-hero (R8) → stops | is-hero only |

Conclusions reached in more than one way:
- muscle-man is-fighter: R1 and R3
- chicken-head is-wise: R4 and R5
- dark-lord is-feared: R6 and R7
- the-savior is-hero: R8 and R10

## 8. Facts

```
muscle-man: 
(has-big-muscles muscle-man) (is-bald muscle-man) (wears-hero-uniform muscle-man) (is-funny muscle-man) (gets-serious-in-fights muscle-man) (has-super-strength muscle-man)

chicken-head:
(has-long-beard chicken-head) (is-old chicken-head) (is-calm chicken-head) (lives-in-temple chicken-head)

dark-lord:
(has-dark-aura dark-lord) (wears-all-black dark-lord) (wears-mask dark-lord) (wants-to-harm-people dark-lord) (loves-sushi dark-lord)

the-savior:
(is-loved-by-everyone the-savior) (is-strongest the-savior) (fights-crime the-savior) (never-lost-a-fight the-savior) (is-selfless the-savior)

hooded-stranger:
(has-super-strength hooded-stranger) (is-selfless hooded-stranger) (never-lost-a-fight hooded-stranger)
```
