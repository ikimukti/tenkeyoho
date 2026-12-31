# Keamanan

## Melaporkan kerentanan

Jangan membuka issue publik berisi detail eksploitasi atau nilai secret. Hubungi pemilik repo (`@ikimukti`) secara pribadi lewat GitHub, sertakan file:baris dan langkah reproduksi tanpa menempelkan kunci API/secret/data lokasi.

## Aturan repo

- Kunci Weatherbit hanya lewat `--dart-define`, tidak pernah tercommit (lihat `AGENTS.md`).
- Rotasi kunci, signing rilis, dan deploy produksi adalah keputusan pemilik repo.
- CI hanya Woodpecker ci.dijoki.in; GitHub Actions tetap mati.
