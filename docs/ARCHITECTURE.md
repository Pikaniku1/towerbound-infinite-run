# Initial Architecture Notes

## Server — `src/server/Services`
Authoritative game rules belong on the server: player profile lifecycle, hero ownership, party validation, recruitment rolls, mission state, combat resolution and rewards.

## Client — `src/client/Controllers`
Input, camera, interface navigation, animations, audio and visual effects belong on the client. The client requests actions but never decides currency, ownership, damage, recruitment outcomes or rewards.

## Shared — `src/shared`
- `Types/`: Luau type contracts shared by client and server.
- `Config/`: safe shared constants; never place secrets here.
- `Remotes/`: remote names and documented contracts. Server code owns creation and validation of remotes.

## Dependency direction
- Server may require shared modules.
- Client may require shared modules.
- Shared modules must not require server-only or client-only modules.
- Never expose private server logic or secrets through shared modules.

## Growth rule
These folders are scaffolding, not a request to implement every system immediately. Add one module only when its milestone is approved.
