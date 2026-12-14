# Phase 8 — Strategic War and Peace

## Purpose

Phase 8 turns the earlier war marker into a claim-authorised strategic conflict loop. War is an abstract historical strategy simulation, not a tactical or operational battle simulator.

## Political authorisation

1. File a political claim with a stated basis and target.
2. Hold the claim meeting.
3. Resolve the council decision.
4. Respect any active truce.
5. Launch the approved campaign against a known independent realm.

A declaration is blocked when the claim is not approved, the opponent is unknown, treasury is below 50 coin, a truce remains active, or a campaign against that opponent is already active. A successful declaration costs 50 coin, slightly reduces stability, increases the opponent's grievance, and records the claim ID and justification.

## Strategic campaign loop

Each war tracks:
- Attacker, defender, target and justification.
- Start day and linked political claim.
- Abstract strategic progress (0–100).
- Comparative military strength.
- War exhaustion, supply, morale and public support (0–100).
- Number of strategic phases and final settlement.

Each strategic phase costs 35 coin and advances the simulation by 30 days. The outcome considers comparative strength, morale, support and supply. Phases update progress, exhaustion, supply, morale, support and both sides' readiness.

A campaign can end in attacker victory after sufficient progress, or defender victory when exhaustion, supply, morale or public support collapses. An attacker victory changes ownership only when a matching territory record exists; the captured settlement begins with reduced public support and prosperity. The player must still govern and rebuild confidence.

## Peace settlements

- **Status quo:** end the campaign without a territorial change.
- **Reparations:** requires at least 35% progress and grants 45 coin.
- **Territorial concession:** requires at least 65% progress. Ownership changes only if a matching simulated territory record exists; the system never fabricates a territory.
- **Declined proposal:** increases war exhaustion and leaves the campaign active.

An accepted settlement records a three-year truce. Truces block another campaign against the same opponent until they expire.

## Interface

The Army tab shows campaign status, progress, comparative strength, exhaustion, supply, morale, public support, justification, phase count and settlement. Players can resolve a strategic phase or choose a peace settlement when its requirements are met. Actions trigger autosave.

## Persistence

War justification, claim linkage, strategic phases, supply, morale, support, settlement, status, progress, strength and truce state are included in the campaign JSON snapshot. Older saves receive safe defaults for newly introduced fields.

## Verification

Tests cover:
- Claim approval and declaration requirements.
- Declaration cost and diplomatic grievance.
- Strategic phase costs, time advancement and logistics.
- Peace settlement thresholds and truce creation.
- Persistence of war logistics and settlement data.
- Existing victory, defeat and save/restore behaviour.

## Scope boundaries

This is a first strategic war-resolution layer, not a finished warfare system. Independent AI war declarations, multi-front theatres, coalitions, occupation administration, deeper diplomatic bargaining and complete inter-polity military AI remain future work. Historical conflicts must be sourced separately; player-led wars in the Oyo campaign are alternate-history outcomes.
