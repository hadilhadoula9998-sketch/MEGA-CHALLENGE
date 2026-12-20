# Online multiplayer implementation plan

## Current status
Online multiplayer is not implemented. The online menu option remains disabled intentionally; there is no deployed game server, matchmaking service, room system, authentication, or network play in this repository.

## Recommended architecture
- Godot 4 client connects to a dedicated authoritative game server.
- The server owns room creation, player admission, round state, timers, scoring, and validation.
- Clients send input intent; clients must not decide their own scores, rewards, or match results.
- Use short-lived room codes for private matches. Do not expose server credentials in the game client.
- Add reconnect tokens with expiry and server-side rate limits.
- Persist only verified match summaries and cosmetic ownership.

## Required server endpoints / messages
1. Create room and return a random room code.
2. Join room after validating the code and capacity.
3. Ready state and start-round synchronization.
4. Replicated player transforms and authoritative round state.
5. Finish event validated by the server.
6. Leave / disconnect / reconnect handling.

## Before enabling the online button
- Choose and provision a publicly reachable host.
- Configure TLS / secure transport and firewall rules.
- Implement server authority, room lifecycle, matchmaking, and persistence.
- Add abuse protection and load tests.
- Test with multiple real devices on separate networks.
- Only then enable the Online button and publish server connection settings.

A local LAN demo or a disabled UI button is not equivalent to internet multiplayer.