# Milestone 01 — Scaffold + Lobby Bootstrap

## Status
- **Selesai (kode & scaffold):** Ya
- **Studio smoke/manual test:** Lulus berdasarkan bukti yang diberikan user (log Output Studio)
- **Tanggal bukti:** 2026-12-06 (log yang diberikan user)

## Tujuan milestone
1. Menyiapkan scaffold proyek Roblox (Rojo + struktur server/client/shared).
2. Membuktikan workflow source-to-Studio berjalan.
3. Membuat bootstrap lobby minimal (client -> server -> client) tanpa sistem gameplay besar.

## Ruang lingkup yang dikerjakan
- Struktur scaffold: `src/server/Services`, `src/client/Controllers`, `src/shared/{Config,Remotes,Types}`.
- Konfigurasi tool: `stylua.toml`, `selene.toml`, `.luaurc`.
- Dokumen kerja: `docs/README.md`, `docs/ARCHITECTURE.md`, `docs/STUDIO_TEST_EVIDENCE.md`.
- Milestone 1 runtime:
  - `src/server/Services/RemotesService.luau` (membuat remote server-authoritative)
  - `src/server/Services/LobbyService.luau` (validasi + respon lobby)
  - `src/client/Controllers/LobbyController.luau` (GUI tes + request/response)
  - update entrypoint `src/server/init.server.luau`, `src/client/init.client.luau`
  - update `src/shared/Remotes/RemoteNames.luau`

## Bukti uji (diberikan user dari Output Studio, saat Play F5)
```text
ContentId: rbxassetid://203785492 failed due to: Asset type does not match requested type  -  Studio
06:23:02.291  Hello world, from server!  -  Server - Server:1
06:23:02.295  [LobbyService] Ready  -  Server - LobbyService:31
06:23:02.295  [Server] Towerbound: Infinite Run bootstrap complete  -  Server - Server:14
06:23:02.683  [LobbyService] Player joined lobby: Pikaniku (1042777045)  -  Server - LobbyService:28
06:23:02.768  Hello world, from client!  -  Client - Client:1
06:23:02.772  [LobbyController] Ready  -  Client - LobbyController:100
06:23:12.240  ContentId: rbxassetid://203785492 failed due to: Asset type does not match requested type  -  Studio
06:25:28.952  [LobbyService] Lobby ping from Pikaniku (1042777045)  -  Server - LobbyService:23
06:25:28.984  [LobbyController] Server response: Lobby siap. Selamat datang, Pikaniku! (Pemain aktif: 1)  -  Client - LobbyController:97
06:25:38.749  [LobbyService] Lobby ping from Pikaniku (1042777045)  -  Server - LobbyService:23
06:25:38.783  [LobbyController] Server response: Lobby siap. Selamat datang, Pikaniku! (Pemain aktif: 1)  -  Client - LobbyController:97
```

## Catatan
- Warning `ContentId rbxassetid://203785492` (sumber: Studio) tidak berasal dari kode repo ini dan tidak memblokir alur bootstrap/lobby.
- Screenshot bukti tambahan dapat disimpan di `docs/` atau ditautkan ke file ini.

## Commit terkait
- `f9f2325` Initial project setup
- `a06e0c8` Initialize Rojo project scaffold
- `e314cfb` Ignore Office temp files
- `5d65df4` Add project scaffold, docs structure, and studio test checklist
- `d525e5f` Add milestone 1 lobby bootstrap smoke flow
- `406d57a` Fix Selene UDim2 offset warnings in LobbyController
