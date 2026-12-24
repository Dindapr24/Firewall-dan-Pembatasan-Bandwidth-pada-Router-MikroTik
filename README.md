# Firewall-dan-Pembatasan-Bandwidth-pada-Router-MikroTik
Nama : Dinda Putri Ramadhani

Kelas : X-TJKT

No absen : 08

Mapel : Mikrotik

MTCNA Willy Wijayanto
 (1)
15.3 MB

buatkan saya project dari file ini dengan 2 kombinasi alat alat nya kabel lan router mikrotik buatkan judul dan langkah langkah nya dengan bahasa yg mudah dimengerti

Saya akan membaca file PDF Anda dulu, termasuk memeriksa apakah ada halaman hasil scan, lalu menyusun proyeknya.

Saya sudah membaca modul "Hero MTCNA" (231 halaman). Dari 231 halaman, ada 16 halaman yang teksnya sangat sedikit. Semuanya sudah saya lihat sebagai gambar: halaman pembatas bab, tabel, diagram, dan satu tangkapan layar Windows di halaman 230. Tidak ada isi lab yang terlewat. Proyek di bawah saya susun dari Lab 1 (akses router), Lab 7 (WAN dari LAN), Lab 15 (DHCP Server) dan Lab 30 (NAT).

Judul Proyek

"Membuat Jaringan Internet Sederhana dengan Router MikroTik dan Kabel LAN"

Alat yang dipakai
Router MikroTik (contoh di modul: hAP).
Kabel LAN, 2 buah:
Kabel 1: sumber internet ke port ether1 router.
Kabel 2: port ether2 router ke laptop.

Selain itu perlu satu laptop dengan aplikasi Winbox (unduh di mikrotik.com/download) dan satu sumber internet yang bisa dicolok dengan kabel LAN, misalnya modem atau router lain. Kedua alat itu saja tidak cukup, karena router butuh sumber internet dan Anda butuh laptop untuk mengaturnya.

Gambaran sederhana

Internet → kabel LAN → ether1 (router MikroTik) → ether2 → kabel LAN → Laptop

Langkah-langkah

Langkah 1: Pasang kabel

Colok kabel dari sumber internet ke ether1.
Colok kabel dari ether2 ke laptop.
Nyalakan router.

Langkah 2: Masuk ke router lewat Winbox

Buka Winbox, lalu klik tab Neighbors dan pilih router Anda.
Pengaturan bawaan pabrik (menurut modul): IP 192.168.88.1, user admin, password kosong.
Klik Connect.

Langkah 3: Ambil internet dari ether1 (DHCP Client)

Buka menu IP → DHCP Client, klik tanda +.
Pada Interface pilih ether1, lalu klik OK.
Tunggu sampai statusnya bound. Artinya router sudah dapat IP dari sumber internet.

Langkah 4: Atur DNS

Buka IP → DNS.
Isi Servers dengan 8.8.8.8 dan centang Allow Remote Requests, lalu OK.

Langkah 5: Beri IP untuk sisi laptop (ether2)

Buka IP → Addresses, klik +.
Address: 192.168.88.1/24, Interface: ether2, lalu OK.

Langkah 6: Aktifkan NAT

Buka IP → Firewall → tab NAT, klik +.
Tab General: Chain srcnat, Out. Interface ether1.
Tab Action: pilih masquerade, lalu OK.
NAT ini yang membuat IP lokal bisa dipakai keluar ke internet. Tanpa NAT, laptop tidak bisa online.

Langkah 7: Bagikan IP otomatis ke laptop (DHCP Server)

Buka IP → DHCP Server → DHCP Setup, lalu isi sesuai urutan berikut dan klik Next di tiap kotak:
Interface: ether2
Address Space: 192.168.88.0/24
Gateway: 192.168.88.1
Addresses to Give Out: 192.168.88.2-192.168.88.254
DNS Server: 8.8.8.8
Lease Time: 1d 00:00:00

Langkah 8: Tes hasilnya

Di laptop, set kartu jaringan ke Obtain IP automatically. Laptop akan mendapat IP seperti 192.168.88.254 dengan gateway 192.168.88.1.
Di New Terminal router, ketik ping 8.8.8.8 lalu ping google.com. Kalau ada balasan (received), router sudah online.
Di laptop, ping juga 8.8.8.8 dan buka google.com di browser.
Cek IP → DHCP Server → Leases untuk melihat laptop yang sudah mendapat IP.
Hasil akhir yang diharapkan

Laptop terhubung lewat kabel LAN ke router MikroTik, otomatis dapat IP, dan bisa browsing internet.

Tips
Kalau router bekas dan konfigurasinya sudah berantakan, reset dulu lewat System → Reset Configuration (modul membahas ini di Lab 12).
Agar lebih rapi, ganti nama router di System → Identity (Lab 3).
Jangan lupa beri password untuk user admin setelah proyek jalan (Lab 5).

Mau saya jadikan dokumen Word atau PDF lengkap dengan halaman judul, tujuan, dan tabel pengujian?

jangan basic konfig

Baik, saya buat yang lebih lanjut. Saya baca dulu lab Firewall dan QoS di modul supaya langkahnya sesuai isi file.

Baik, kali ini saya buat yang lebih lanjut. Proyek ini memakai materi Firewall (Lab 22, 24, 27, 28) dan QoS (Lab 41, 42, 43) dari modul. Alatnya tetap dua: kabel LAN dan router MikroTik, ditambah laptop untuk mengatur dan menguji.

Judul Proyek

"Membangun Jaringan Terkelola dan Aman: Firewall dan Pembatasan Bandwidth dengan Router MikroTik"

Tujuan
Hanya laptop admin yang boleh mengatur router lewat Winbox.
Situs tertentu tidak bisa dibuka oleh client.
Kecepatan internet dibagi adil ke semua client.
Alat
Router MikroTik
Kabel LAN: ether1 ke sumber internet, ether2 ke laptop
Laptop dengan Winbox (sebagai admin dan penguji)

Syarat awal: router sudah online dan laptop sudah bisa internet, yaitu DHCP Client di ether1, NAT masquerade, dan IP ether2 192.168.88.1/24. Dalam contoh ini laptop admin memakai IP 192.168.88.2.

Tahap 1: Amankan akses router (Lab 22 dan 24)

1.1 Hanya laptop admin yang boleh Winbox. Buka IP → Firewall → Filter Rules → +:

Chain input, Protocol tcp, Dst. Port 8291
Src. Address 192.168.88.2, centang tanda ! (artinya "selain IP ini")
Action drop

Modul menyebut satu rule dengan tanda "!" ini lebih hemat resource daripada dua rule (accept lalu drop).

CLI:

/ip firewall filter add chain=input protocol=tcp dst-port=8291 src-address=!192.168.88.2 action=drop

Hati-hati: kalau salah IP, Anda bisa terkunci. Winbox lewat MAC address masih bisa dipakai untuk masuk lagi.

1.2 Catat siapa yang mem-ping router. Rule baru: Chain input, Protocol icmp, Action log, lalu lihat hasilnya di menu Log.

/ip firewall filter add chain=input protocol=icmp action=log log-prefix="Ngeping"

Cara uji: ubah IP laptop ke 192.168.88.3, lalu coba Winbox via IP. Hasilnya harus gagal (connecting...). Kembalikan ke .2 dan harus berhasil.

Urutan rule penting. Rule dengan nomor kecil diproses lebih dulu. Kalau rule drop ditaruh paling atas, semua akses ikut terblokir (dijelaskan di Lab 22).

Tahap 2: Blokir situs web (Lab 27 dan 28)

2.1 Buat daftar situs terlarang. Buka IP → Firewall → Address Lists → +:

Name blokir-web, Address detik.com (contoh; ganti sesuai kebutuhan)
Router mencari IP-nya sendiri, jadi router harus sedang online.

2.2 Pasang rule blokir. Filter Rules → +:

Chain forward, tab Advanced → Dst. Address List blokir-web, Action drop
/ip firewall address-list add list=blokir-web address=detik.com
/ip firewall filter add chain=forward dst-address-list=blokir-web action=drop

2.3 (Opsional) Blokir berdasarkan kata. Chain forward, Advanced → Content idn, Action drop. Semua situs yang mengandung kata "idn" akan terblokir.

Cara uji: buka detik.com di browser, harus gagal. Lihat kolom Bytes pada rule, angkanya akan naik. Matikan rule (tombol X) dan situs bisa dibuka lagi.

Catatan dari modul: situs yang punya banyak IP publik kadang lolos kalau hanya satu IP yang diblokir, dan mode dynamic kadang tidak menampilkan semua IP. Karena itu pakai address list dan tes ulang.

Tahap 3: Bagi bandwidth adil (Lab 41 sampai 43)

3.1 Buat tipe antrian PCQ. Buka Queues → Queue Types → +:

pcq-download: Kind pcq, Rate 1M, Classifier dst-address
pcq-upload: Kind pcq, Rate 1M, Classifier src-address

3.2 Pasang di Simple Queue. Queues → Simple Queues → +:

Name limit-lan, Target 192.168.88.0/24
Max Limit upload/download sesuai paket internet Anda (contoh 5M/5M)
Tab Advanced → Queue Type: upload pcq-upload, download pcq-download
/queue type add name=pcq-download kind=pcq pcq-rate=1M pcq-classifier=dst-address
/queue type add name=pcq-upload kind=pcq pcq-rate=1M pcq-classifier=src-address
/queue simple add name=limit-lan target=192.168.88.0/24 max-limit=5M/5M queue=pcq-upload/pcq-download

3.3 (Opsional) Tambah burst untuk laptop admin, sesuai Lab 42. Simple Queue baru dengan Target 192.168.88.2:

Max Limit 1M/1M, Burst Limit 2M, Burst Threshold 718k, Burst Time 7 detik
Kecepatan awal 1 Mbps, lalu naik sementara ke 2 Mbps selama 7 detik.
Pindahkan queue ini ke atas limit-lan agar diproses lebih dulu.

Cara uji: buka speedtest (modul memakai speedtest.cbn.id) dari laptop. Kecepatan tidak boleh melebihi batas yang Anda set. Kalau ada dua client, kecepatan terbagi rata.

Tabel pengujian (isi saat praktik)
No	Skenario	Hasil yang diharapkan	Berhasil?
1	Winbox dari IP .2	Berhasil	
2	Winbox dari IP .3	Ditolak	
3	Ping ke router	Muncul di Log	
4	Buka situs terblokir	Gagal	
5	Buka situs lain	Berhasil	
6	Speedtest	Sesuai batas	
Hasil akhir

Jaringan LAN yang aman dari akses sembarangan, bisa memblokir situs tertentu, dan kecepatannya dibagi adil.

Saya belum menguji konfigurasi ini di router fisik. Langkahnya saya ambil dari lab di modul, tapi perintah CLI-nya saya susun sendiri. Sebaiknya tes dulu di router yang tidak dipakai produksi.

Mau saya jadikan dokumen Word atau PDF lengkap dengan halaman judul dan tabel pengujian?

pakeii wlan bukan ether 1

Saya baca dulu Lab 6 di modul (sumber internet via wireless) supaya langkahnya sesuai.

Baik, sumber internet sekarang lewat wlan1 (WiFi), bukan ether1. Dalam proyek ini wlan1 jadi pintu masuk internet (WAN), dan ether2 lewat kabel LAN ke laptop jadi sisi client. Langkahnya saya sesuaikan dengan Lab 6 di modul.

Judul Proyek

"Membangun Jaringan Terkelola dan Aman dengan Internet dari WiFi: Firewall dan Pembatasan Bandwidth pada Router MikroTik"

Alat
Router MikroTik (yang punya wlan1)
1 kabel LAN: ether2 ke laptop
Sumber internet WiFi, misalnya hotspot HP atau modem WiFi (contoh di modul: SSID Willy)
Laptop dengan Winbox
Gambaran

Internet (WiFi) → wlan1 (router MikroTik) → ether2 → kabel LAN → Laptop (192.168.88.2)

Tahap 0: Hubungkan router ke internet lewat wlan1 (Lab 6)

Kalau router masih berisi pengaturan bawaan, reset dulu di System → Reset Configuration. Centang No Default Configuration.

Aktifkan wlan1. Buka Wireless → WiFi Interfaces, klik wlan1, lalu klik tanda centang biru (Enable).
Mode station. Klik dua kali wlan1, set Mode ke station. Mode ini dipakai sebagai penerima (client) WiFi.
Scan dan pilih WiFi. Klik tombol Scan → Start, pilih SSID sumber internet, lalu Connect.
Password WiFi. Buka tab Security Profiles, tambahkan profile berisi password WiFi, lalu pasang di wlan1. Kalau WiFi tanpa password, langkah ini dilewati.
Minta IP otomatis. Buka IP → DHCP Client → +, Interface wlan1, lalu OK. Tunggu statusnya bound.
DNS. Buka IP → DNS, isi 8.8.8.8, centang Allow Remote Requests.
NAT. Buka IP → Firewall → NAT → +: Chain srcnat, Out. Interface wlan1, Action masquerade.
IP untuk laptop. Buka IP → Addresses → +: 192.168.88.1/24, Interface ether2.
DHCP Server (opsional, kalau tidak mau set IP laptop manual). Buka IP → DHCP Server → DHCP Setup, pilih ether2, address space 192.168.88.0/24, gateway 192.168.88.1, pool 192.168.88.2-192.168.88.254, DNS 8.8.8.8.
Tes. Di New Terminal jalankan ping 8.8.8.8 dan ping google.com. Lalu tes juga dari laptop.

Versi CLI (saya susun sendiri, bukan dari modul):

/interface wireless security-profiles add name=wifi-sumber mode=dynamic-keys authentication-types=wpa2-psk wpa2-pre-shared-key=PASSWORD_WIFI
/interface wireless set wlan1 mode=station ssid=NAMA_WIFI security-profile=wifi-sumber disabled=no
/ip dhcp-client add interface=wlan1 disabled=no
/ip dns set servers=8.8.8.8 allow-remote-requests=yes
/ip firewall nat add chain=srcnat out-interface=wlan1 action=masquerade
/ip address add address=192.168.88.1/24 interface=ether2

Ganti NAMA_WIFI dan PASSWORD_WIFI dengan milik Anda.

Tahap 1: Amankan akses router (Lab 22 dan 24)

1.1 Hanya laptop admin yang boleh Winbox.

/ip firewall filter add chain=input protocol=tcp dst-port=8291 src-address=!192.168.88.2 action=drop

Tanda ! artinya "selain IP ini". Satu rule ini cukup dan lebih hemat resource daripada dua rule. Kalau salah IP, Anda bisa terkunci. Winbox lewat MAC address masih bisa dipakai untuk masuk lagi.

1.2 Catat siapa yang mem-ping router.

/ip firewall filter add chain=input protocol=icmp action=log log-prefix="Ngeping"

Hasilnya muncul di menu Log.

Uji: ubah IP laptop ke 192.168.88.3, Winbox via IP harus gagal. Kembalikan ke .2, harus berhasil.

Tahap 2: Blokir situs web (Lab 27 dan 28)
/ip firewall address-list add list=blokir-web address=detik.com
/ip firewall filter add chain=forward dst-address-list=blokir-web action=drop

Opsional, blokir berdasarkan kata (Lab 28): Chain forward, Advanced → Content idn, Action drop.

Uji: buka detik.com, harus gagal. Kolom Bytes pada rule akan naik. Situs lain tetap bisa dibuka. Router harus online lewat wlan1 agar IP situs bisa ditemukan.

Tahap 3: Bagi bandwidth adil (Lab 41 sampai 43)
/queue type add name=pcq-download kind=pcq pcq-rate=1M pcq-classifier=dst-address
/queue type add name=pcq-upload kind=pcq pcq-rate=1M pcq-classifier=src-address
/queue simple add name=limit-lan target=192.168.88.0/24 max-limit=5M/5M queue=pcq-upload/pcq-download

Sesuaikan max-limit dengan kecepatan WiFi sumber Anda. Opsional burst untuk laptop admin (Lab 42): target 192.168.88.2, Max Limit 1M/1M, Burst Limit 2M, Burst Threshold 718k, Burst Time 7 detik.

Uji: speedtest dari laptop, hasilnya tidak boleh melebihi batas.

Tabel pengujian
No	Skenario	Hasil yang diharapkan	Berhasil?
1	Ping 8.8.8.8 dari router	Reply	
2	Laptop buka internet	Berhasil	
3	Winbox dari IP .2	Berhasil	
4	Winbox dari IP .3	Ditolak	
5	Ping ke router	Tercatat di Log	
6	Buka situs terblokir	Gagal	
7	Speedtest	Sesuai batas	
Catatan
Karena wlan1 dipakai sebagai penerima WiFi, router tidak bisa sekaligus jadi hotspot lewat wlan1.
Kalau sinyal WiFi sumber lemah, kecepatan ikut turun. Itu bukan kesalahan konfigurasi.
Saya belum menguji ini di router fisik, jadi tes dulu di router yang tidak dipakai produksi.

Mau saya jadikan dokumen Word atau PDF?

Uji: ubah IP laptop ke 192.168.88.3, Winbox via IP harus gagal. Kembalikan ke .2, harus berhasil. cara ganti ip nya dimana dimenu winbox apaa

Ganti IP laptop bukan di Winbox, tapi di pengaturan jaringan laptop (Windows). Winbox hanya mengatur router.

Cara ganti IP laptop (Windows)
Tekan Windows + R, ketik ncpa.cpl, lalu Enter.
Klik kanan adapter Ethernet (yang tersambung kabel LAN ke ether2), pilih Properties.
Klik dua kali Internet Protocol Version 4 (TCP/IPv4).
Pilih Use the following IP address, lalu isi:
IP address: 192.168.88.3 (untuk uji gagal) atau 192.168.88.2 (untuk uji berhasil)
Subnet mask: 255.255.255.0
Default gateway: 192.168.88.1
DNS server: 8.8.8.8
Klik OK.
Untuk kembali otomatis, pilih Obtain an IP address automatically.

Di Winbox, ketik 192.168.88.1 di kolom Connect To, bukan lewat tab Neighbors dengan MAC address. Lewat MAC address, rule firewall IP tidak berlaku, jadi hasilnya akan tetap berhasil.

Hati-hati bentrok dengan DHCP Server

Kalau Anda mengaktifkan DHCP Server dengan pool 192.168.88.2-192.168.88.254, IP .2 bisa saja dibagikan ke perangkat lain. Sebaiknya ubah pool menjadi 192.168.88.10-192.168.88.254. Di Winbox: IP → DHCP Server → tab Networks / Pools → Pools, lalu edit range-nya. Dengan begitu IP .2 sampai .9 aman dipakai manual untuk admin.

Alternatif tanpa ganti IP laptop

Kalau tidak mau mengutak-atik IP laptop, ubah rule di Winbox:

Buka IP → Firewall → Filter Rules.
Klik dua kali rule Winbox (port 8291).
Ganti Src. Address dari 192.168.88.2 menjadi IP lain, misalnya 192.168.88.50, lalu OK.
Sambungkan ulang Winbox lewat IP. Hasilnya harus gagal (tapi koneksi yang sudah terbuka biasanya tetap hidup, jadi tutup Winbox dulu lalu buka lagi).
Kembalikan ke IP laptop yang benar.

Kalau sampai terkunci, masuk lagi lewat Winbox tab Neighbors (pakai MAC address), lalu perbaiki rule-nya.

queue simple add name=limit-lan target=192.168.88.0/24 max-limit=5M/5M queue=pcq-upload/pcq-download menu nya apa aja langkah langkah

Perintah itu terdiri dari dua bagian, yaitu membuat tipe antrian (PCQ) lalu memasangnya di Simple Queue. Langkahnya di Winbox:

Bagian A: Buat tipe antrian PCQ

1. Tipe untuk download

Klik menu Queues di sebelah kiri Winbox.
Buka tab Queue Types, lalu klik tanda +.
Isi:
Type Name: pcq-download
Kind: pcq
Rate: 1M
Classifier: centang Dst. Address saja
Klik OK.

2. Tipe untuk upload

Masih di tab Queue Types, klik + lagi.
Isi:
Type Name: pcq-upload
Kind: pcq
Rate: 1M
Classifier: centang Src. Address saja
Klik OK.
Bagian B: Pasang di Simple Queue
Di menu Queues, buka tab Simple Queues, lalu klik +.
Di tab General, isi:
Name: limit-lan
Target: 192.168.88.0/24
Max Limit, kolom Target Upload: 5M
Max Limit, kolom Target Download: 5M
Buka tab Advanced, bagian Queue Type:
Kotak pertama (upload): pilih pcq-upload
Kotak kedua (download): pilih pcq-download
Klik OK.

Pada perintah CLI, bagian queue=pcq-upload/pcq-download artinya upload/download, dan urutannya sama dengan dua kotak di tab Advanced.

Arti singkat tiap isian
Target: siapa yang dibatasi, di sini seluruh jaringan LAN 192.168.88.0/24.
Max Limit: total kecepatan maksimal untuk semua client. Sesuaikan dengan kecepatan WiFi sumber Anda.
PCQ Rate 1M: tiap client dibatasi maksimal 1 Mbps.
Classifier: pengelompokan per client. Download dikelompokkan berdasarkan IP tujuan, upload berdasarkan IP asal.
Cara cek
Di Simple Queues, queue limit-lan harus muncul tanpa tanda merah atau abu-abu (artinya aktif).
Buka speedtest dari laptop. Hasilnya tidak boleh melebihi 1 Mbps per client, dan total semua client tidak melebihi 5 Mbps.
Kolom Rate di Simple Queues akan bergerak saat ada lalu lintas.

Kalau laptop Anda yang satu-satunya client, speedtest akan mentok di 1 Mbps, bukan 5 Mbps. Itu normal karena batas per client adalah PCQ Rate. Kalau mau satu client bisa sampai 5 Mbps, naikkan Rate PCQ ke 5M atau kosongkan.

pengertian dan manfaat tentang project ini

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
