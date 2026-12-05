# Bukti Uji Roblox Studio

Gunakan file ini untuk mencatat bukti bahwa proyek Towerbound berhasil disinkronkan dan dijalankan di Roblox Studio.

## Info uji
- Tanggal: 6 December 2026
- Penguji: James William
- Branch/commit:
- Versi Rojo (`rojo --version`): lupa
- Nama file place Roblox (`.rbxl`/`.rbxlx`): TOWERBOUND.rblx

## 1) Rojo connect / sinkron
- [yes ] `rojo serve` berjalan tanpa error
- [yes ] Plugin Rojo di Studio berhasil connect ke `localhost:34872`
- [yes ] Folder/script hasil sinkron terlihat di Explorer

**Screenshot (wajib):**
- [gaperlu ] Screenshot terminal yang menampilkan `rojo serve` aktif
- [ gaperlu] Screenshot Roblox Studio (Rojo plugin connected)

_Tempel screenshot di sini:_

## 2) Smoke test WorkflowProbe
Langkah:
1. Ubah `src/shared/WorkflowProbe.luau` (field `Message`) ke string uji.
2. Simpan file.
3. Jalankan di Command Bar Studio:

```lua
local sharedFolder = game:GetService("ReplicatedStorage"):FindFirstChild("Shared")
assert(sharedFolder, "Shared folder tidak ditemukan")
local probe = require(sharedFolder:WaitForChild("WorkflowProbe"))
print("ROJO_SMOKE_TEST:", probe.Message)
```

Hasil yang diharapkan:
- Output menampilkan `ROJO_SMOKE_TEST:` diikuti string uji yang sama dengan yang ada di file sumber.

**Screenshot (wajib):**
- [ ] Screenshot perubahan `WorkflowProbe.luau` di editor
- [ ] Screenshot Output Studio yang menampilkan `ROJO_SMOKE_TEST: ...`

_Tempel screenshot di sini:_

## 3) Play test dasar
- [ ] Play (F5) berjalan tanpa error merah yang tidak diharapkan
- [ ] Output menampilkan log server: `Hello world, from server!`
- [ ] Output menampilkan log client: `Hello world, from client!`
![alt text](image.png)
**Screenshot (opsional tapi disarankan):**
- [ ] Screenshot Play test + Output

_Tempel screenshot di sini:_
![alt text](image-1.png)
terdapat tulisan : " ContentId: rbxassetid://203785492 failed due to: Asset type does not match requested type  -  Studio"

## Catatan masalah
- Error/peringatan:
- Penyebab dugaan:
- Tindakan lanjut:


Output dari roblox studio saat testing :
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