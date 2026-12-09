# Phase 7 — Campaign Persistence

## Scope

Phase 7 adds local campaign persistence for the first playable Oyo stewardship campaign.

- Three manual save slots.
- A separate rolling autosave.
- Continue from the atlas using the latest autosave.
- Load a selected manual slot from an active campaign.
- Save on application lifecycle transitions and periodically during simulation.
- Versioned JSON envelopes with UTC save timestamps.
- Invalid, truncated, unsupported-version and malformed records are treated as unavailable instead of crashing the game.

## Saved state

The version 1 snapshot includes campaign identity and progress, date and simulation speed, treasury, food, knowledge, stability, campaign outcome, objectives' underlying flags, development projects, pending provincial and throne decisions, technology, household milestones, territories, people and their attributes, chronicle entries, wars, claims, truces, political relationships, training, heroes, generals, spies, guild membership, religions and covert-plot records.

The campaign is restored paused so the player can orient themselves before time resumes.

## Storage and compatibility

Data is stored locally through SharedPreferences. The save envelope has a version field and an ISO-8601 UTC timestamp. Version 1 is intentionally explicit: future schema changes must add migration logic rather than silently interpreting unknown data as version 1.

This is local-device storage, not cloud sync. Uninstalling the app or clearing its app data may remove saves. Cloud backup, cross-device sync, profile management and save encryption are not part of Phase 7.

## Verification

The simulation test suite includes a save/restore round-trip covering day, economy, project completion, people, territories, resolved claims and chronicle history. The full Flutter analyze and test workflow remains the release gate.
