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

**Screenshot (opsional tapi disarankan):**
- [ ] Screenshot Play test + Output

_Tempel screenshot di sini:_

## 4) Milestone 1 - Lobby bootstrap (client -> server)
- [ ] Saat Play, muncul GUI "Towerbound Lobby (Tes)" dengan tombol "Tes Koneksi Lobby"
- [ ] Klik tombol menampilkan status mengirim permintaan
- [ ] Server membalas pesan lobby (nama player + jumlah pemain aktif)
- [ ] Output menampilkan log `[LobbyService] Lobby ping from ...`
- [ ] Output menampilkan log `[LobbyController] Server response: ...`

**Screenshot (wajib):**
- [ ] Screenshot GUI lobby di Play test
- [ ] Screenshot Output log request/response lobby

_Tempel screenshot di sini:_

## Catatan masalah
- Error/peringatan:
- Penyebab dugaan:
- Tindakan lanjut:
