# Rule-Based Expert System in Racket

A small rule-based expert system written in Racket for Project 2 of CSC 3315. It has two knowledge bases: one identifies animals from their properties (D1), and the other works out the role a cartoon character plays in its show (D4).

Team: Badr, Reda, Kaouthar, Jihane.

## What's in it

| File | What it does |
|---|---|
| `animals.kb` | The animal knowledge base (D1): 15 rules and 37 facts about the test animals. |
| `cartoons.kb` | The cartoon knowledge base (D4): 22 rules and 38 facts about the characters. |
| `D4-cartoon-domain.md` | The design of the cartoon domain: observations, rules, reasoning chains and the choices we made. |
| `load.rkt` | Reads a knowledge base and indexes it in three hash tables: facts by name, rules by what they conclude, and rules by what they need. |
| `unify.rkt` | Unification (AIMA 3rd ed., Fig. 9.1), plus substitution and variable renaming. |
| `forward.rkt` | Forward chaining (AIMA 3rd ed., Fig. 9.3). Not finished yet. |
| `tests.rkt` | RackUnit tests for unification and for loading the animal knowledge base. |
| `try-load.rkt` | Checks that `load.rkt` reads both knowledge bases with the right numbers of rules and facts. |

Each `.kb` file has two blocks, written as Racket lists:

1. `(rules ...)`: the if–then rules.
2. `(facts ...)`: the facts about the test individuals.

`load.rkt` finds each block by its name, so the order of the blocks doesn't matter. The facts can be changed without touching the rules.

## Choosing the knowledge base

`load.rkt` reads `animals.kb` unless the `KB` environment variable names another file. A file name with no folder is looked up next to `load.rkt`. Set `KB` before running any program that uses `load.rkt`, and clear it afterwards.

In PowerShell:

```powershell
$env:KB = "cartoons.kb"      # use the cartoon knowledge base
Remove-Item Env:KB           # back to animals.kb
```

In Bash:

```bash
export KB=cartoons.kb        # use the cartoon knowledge base
unset KB                     # back to animals.kb
```

## Running the tests

You need [Racket](https://racket-lang.org/). From the repository folder, run:

```
raco test tests.rkt
racket try-load.rkt
```

Run `tests.rkt` with `KB` not set: its tests expect the animal knowledge base. `try-load.rkt` sets `KB` itself for each check.

## Notation

- A fact: `(has-hair chester)` means "Chester has hair."
- A rule: `(R1 (if (has-hair ?x)) (then (mammal ?x)))` means "if ?x has hair, then ?x is a mammal."
- Words that start with `?` are variables. When a rule lists several conditions, all of them must hold.
- Unifying `(has-hair ?x)` with `(has-hair chester)` gives the bindings `((?x chester))`. When two expressions can't be unified, the result is `#f`.

## The animal rules

| Rule | If | Then |
|---|---|---|
| R1 | has hair | mammal |
| R2 | gives milk | mammal |
| R3 | has feathers | bird |
| R4 | flies, lays eggs | bird |
| R5 | mammal, eats meat | carnivore |
| R6 | mammal, pointed teeth, claws, forward-pointing eyes | carnivore |
| R7 | mammal, has hooves | ungulate |
| R8 | mammal, chews cud | ungulate |
| R9 | mammal, carnivore, tawny, dark spots | cheetah |
| R10 | mammal, carnivore, tawny, black stripes | tiger |
| R11 | ungulate, long legs, long neck, tawny, dark spots | giraffe |
| R12 | ungulate, white, black stripes | zebra |
| R13 | bird, does not fly, long legs, long neck, black and white | ostrich |
| R14 | bird, does not fly, swims, black and white | penguin |
| R15 | bird, good flyer | albatross |

## Test animals

Between them, the test animals make every rule from R1 to R15 fire at least once.

| Animal | What the rules conclude |
|---|---|
| chester | cheetah |
| tara | tiger |
| gerry | giraffe |
| zola | zebra |
| olive | ostrich |
| pablo | penguin |
| alba | albatross |
| mystery1 | mammal only: not enough facts to name the species |
| mystery2 | mammal and carnivore only: not enough facts to name the species |

## The cartoon domain

The cartoon knowledge base answers the question "What role does a cartoon character play in its show?" Its 22 rules and the reasons behind them are in `D4-cartoon-domain.md`.

| Characters | What the rules conclude |
|---|---|
| spider-man | main-hero |
| toothless | sidekick |
| pink-panther | trickster |
| tom, evil-queen, ursula, mother-gothel, hans, dame-devin | villain |
| snow-white, ariel, raiponce, elsa, blair-willows | is-hero |
| angelo | is-clever only: not enough facts to name the role |
