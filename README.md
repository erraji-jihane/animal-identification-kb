# Rule-Based Expert System in Racket

A small rule-based expert system written in Racket for Project 2 of CSC 3315. It has two knowledge bases: one identifies animals from their properties (D1), and the other works out the role a cartoon character plays in its show (D4). It reasons over them with forward chaining (D2) and backward chaining (D3).

## Team

- **Badr:** backward chaining (D3, `backward.rkt`).
- **Reda:** the cartoon domain design (D4, `D4-cartoon-domain.md`).
- **Kaouthar:** finished forward chaining (D2, `forward.rkt`).
- **Jihane:** the animal knowledge base, loader, unification and tests (D1), the cartoon knowledge base (`cartoons.kb`), and this repository.

## What's in it

| File | What it does |
|---|---|
| `animals.kb` | The animal knowledge base (D1): 15 rules and 37 facts about the test animals. |
| `cartoons.kb` | The cartoon knowledge base (D4): 22 rules and 38 facts about the characters. |
| `D4-cartoon-domain.md` | The design of the cartoon domain: observations, rules, reasoning chains and the choices we made. |
| `load.rkt` | Reads a knowledge base and indexes it in three hash tables: facts by name, rules by what they conclude, and rules by what they need. `fact-known?` checks whether an exact fact is in the file. |
| `unify.rkt` | Unification (AIMA 3rd ed., Fig. 9.1), plus substitution and variable renaming. |
| `forward.rkt` | Forward chaining (D2, AIMA 3rd ed., Fig. 9.3). Prints each derived fact and its rule. `save-derived` writes the derived facts to `derived.kb`. |
| `backward.rkt` | Backward chaining (D3, AIMA 3rd ed., Fig. 9.6), with cycle detection. `query` returns every instance of a goal it can prove. |
| `try-load.rkt` | Checks that `load.rkt` reads both knowledge bases with the right numbers of rules and facts. |
| `tests-cartoons.rkt` | Backward-chaining tests on the cartoon knowledge base. |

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
raco test .
```

This runs every test in the folder and `try-load.rkt`. Run it with `KB` not set: most tests expect the animal knowledge base. `try-load.rkt` and `tests-cartoons.rkt` set `KB` themselves.

The tests sit in a `(module+ test ...)` block at the bottom of the file they check: `unify.rkt`, `load.rkt` and `backward.rkt` each have one. The cartoon tests are in `tests-cartoons.rkt`. To run one file's tests, use `raco test unify.rkt`, for example. `racket unify.rkt` runs nothing, because `racket` skips the test block.

## Running forward and backward chaining

These commands work in PowerShell and in Bash. They use the animal knowledge base unless `KB` is set.

Forward chaining prints every derived fact, each with the rule that concluded it and the facts it used:

```
racket -l racket/base -t forward.rkt -e "(show-forward)"
```

Backward chaining answers one question. This prints `'((cheetah chester))`:

```
racket -l racket/base -t backward.rkt -e "(query '(cheetah ?x))"
```

With `KB` set to `cartoons.kb`, try `(query '(villain ?x))` or `(query '(main-hero ?x))`.

To save the facts that forward chaining concludes, run:

```
racket -l racket/base -t forward.rkt -e "(save-derived)"
```

This writes every derived fact, but not the given ones, to `derived.kb` next to `forward.rkt`, and replaces the old `derived.kb` each time. The first line says which knowledge base the facts came from. The `.kb` knowledge base files are never changed. `derived.kb` is not in the repository: git ignores it.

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

