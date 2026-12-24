# Firewall-dan-Pembatasan-Bandwidth-pada-Router-MikroTik
Nama : Dinda Putri Ramadhani

Kelas : X-TJKT

No absen : 08

Mapel : Mikrotik
 
Pengertian Project

Project ini membangun jaringan kecil dengan router MikroTik sebagai pusat pengatur. Router mengambil internet dari WiFi lewat wlan1, lalu membagikannya ke laptop lewat kabel LAN di ether2. Setelah internet jalan, router diberi tiga pengaturan tambahan.

Firewall adalah "satpam" jaringan. Ia memeriksa lalu lintas data yang lewat, lalu memutuskan mana yang boleh dan mana yang diblokir.
Pemblokiran situs adalah bagian firewall yang menolak akses ke situs tertentu lewat address list.
Manajemen bandwidth (QoS) membatasi dan membagi kecepatan internet. Di project ini dipakai Simple Queue dan PCQ, supaya tiap pengguna dapat jatah yang adil.

Singkatnya, project ini bukan sekadar membuat laptop bisa internetan, tetapi membuat jaringan yang aman dan terkontrol.

<img width="404" height="257" alt="image" src="https://github.com/user-attachments/assets/209dc1c9-dcf5-4b49-b40e-e0efff67c52c" />
 
Manfaat Project

1. Keamanan router meningkat. Hanya laptop admin yang bisa masuk ke pengaturan router lewat Winbox. Orang lain di jaringan yang sama tidak bisa mengubah konfigurasi. Percobaan ping ke router juga tercatat di log, jadi Anda bisa tahu kalau ada yang mengintip.

2. Akses internet bisa dikendalikan. Situs tertentu bisa diblokir, misalnya situs yang mengganggu belajar atau bekerja. Cocok untuk sekolah, kantor kecil, warnet, atau rumah.

3. Kecepatan internet terbagi adil. Tanpa pembatasan, satu orang yang mengunduh file besar bisa membuat yang lain lambat. Dengan PCQ, kecepatan dibagi rata ke semua pengguna.

4. Bisa memakai internet dari WiFi. Tidak perlu kabel dari modem. Cukup hotspot HP atau WiFi yang ada, lalu router meneruskannya lewat kabel LAN yang lebih stabil ke laptop.

5. Sarana belajar yang praktis. Project ini melatih kemampuan dasar sampai menengah yang diujikan di MTCNA, yaitu DHCP, NAT, wireless station, firewall filter, address list, dan queue. Alatnya hanya satu router dan satu kabel LAN, sehingga mudah dipraktikkan sendiri.

Contoh penerapan di dunia nyata
Laboratorium komputer sekolah: situs hiburan diblokir saat jam pelajaran, dan setiap komputer dapat jatah internet sama.
Kantor kecil atau warung: hanya admin yang boleh mengatur router.
Rumah: anak-anak tidak mengakses situs tertentu, dan streaming tidak menghabiskan semua kecepatan.
