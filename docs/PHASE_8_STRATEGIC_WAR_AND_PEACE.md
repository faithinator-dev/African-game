# Phase 8 — Strategic War and Peace Resolution

## Purpose

Phase 8 turns the previous war marker into a strategic conflict loop. War remains an abstract political and military simulation; it does not provide tactical or operational battle instructions.

## Political authorisation

The existing claim system remains the gateway to an inter-polity campaign:

1. File a political claim with a stated basis and target.
2. Hold the claim meeting.
3. Resolve the council decision.
4. Respect any active truce.
5. Launch the approved campaign.

A claim campaign now records the target, opponent, start day and initial comparative military strength. A claim does not automatically transfer territory.

## Strategic campaign loop

Each active war tracks:

- Attacker and defender.
- Target settlement.
- Start day.
- Abstract strategic progress (0–100).
- Comparative military strength.
- War exhaustion (0–100).
- Status: active, attacker victory, defender victory or negotiated peace.

A strategic phase costs 35 coin and advances the simulation by 30 days. Comparative strength influences progress and exhaustion. The campaign ends in attacker victory when progress reaches 100, or in defender victory when exhaustion reaches 72 first. These are intentionally abstract campaign-level outcomes, not tactical battle simulations.

On attacker victory, a matching target territory changes to the player's realm and suffers a modest short-term public-support and prosperity penalty. The player must still govern and rebuild confidence. A defender victory ends the campaign without transferring territory.

## Peace

An active campaign can be ended through a negotiated peace decision. Acceptance records a three-year truce with the opponent and improves realm stability modestly. A declined proposal increases war exhaustion. Existing truce rules continue to block a new claimed campaign until the truce expires.

## Interface

The Army tab now contains a War & Peace section showing each campaign's status, progress, comparative strength, exhaustion and start date. It provides controls to resolve a strategic phase or negotiate peace. These decisions trigger autosave.

## Persistence

War status, progress, comparative strength, exhaustion, start day and truce state are included in the existing campaign JSON snapshot. Older saves without the new optional fields load with safe defaults.

## Verification

Simulation tests cover:
- Progression from an active war to a defined victory.
- Negotiated peace and truce creation.
- Insufficient treasury and closed-campaign guards.
- Save/restore of strategic campaign progress and outcome.

## Scope boundaries

Phase 8 is a first strategic war-resolution layer, not a complete grand-strategy warfare system. Independent AI war decisions, multi-front logistics, coalition wars, formal peace terms such as reparations, occupation administration, and fully simulated inter-polity diplomacy remain future work. Historical conflicts must be sourced separately; the first playable Oyo scenario's player-led wars are alternate-history outcomes.
