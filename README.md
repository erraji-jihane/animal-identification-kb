# Animal Identification Knowledge Base

A small rule-based knowledge base that identifies animals from their properties. It is part of Project 2, Deliverable 1, for CSC 3315.

Team: Jihane, Reda, Badr, Kaouthar.

## What's in it

This repository holds one file, `animals.kb`. It has two blocks, written as Racket lists:

1. `(rules ...)`: 15 if–then rules, R1 to R15.
2. `(facts ...)`: the properties of the test animals.

The facts can be changed without touching the rules.

## Notation

- A fact: `(has-hair chester)` means "Chester has hair."
- A rule: `(R1 (if (has-hair ?x)) (then (mammal ?x)))` means "if ?x has hair, then ?x is a mammal."
- Words that start with `?` are variables. When a rule lists several conditions, all of them must hold.

## The rules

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
