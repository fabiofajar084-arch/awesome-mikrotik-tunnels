🗺️ Ringkasan Topologi & Alokasi IPRouter R1 (Atas) 🔼ether2 ➡️ 170.12.15.1/29 (ke arah R2) 🔗ether3 ➡️ 170.12.30.1/29 (ke arah R3) 🔗Router R2 (Kiri Bawah) ↙️ether1 ➡️ 170.12.15.2/29 (ke arah R1) 🔗ether2 ➡️ 192.168.1.1/29 (jaringan LAN R2) 💻EoIP Tunnel ➡️ remote-address=170.12.30.2, tunnel-id=10 🚇Bridge ➡️ tunneleoip (memasukkan ether1 dan interface EoIP) 🌉Router R3 (Kanan Bawah) ↘️ether1 ➡️ 170.12.30.2/29 (ke arah R1) 🔗ether2 ➡️ 192.168.2.1/29 (jaringan LAN R3) 💻EoIP Tunnel ➡️ remote-address=170.12.15.2, tunnel-id=10 🚇Bridge ➡️ tunneleoip (memasukkan ether1 dan interface EoIP) 🌉📋 Tabel Rincian Konfigurasi per RouterKomponenRouter R1 (Atas) 🔼Router R2 (Kiri Bawah) ↙️Router R3 (Kanan Bawah) ↘️Identity 🏷️r1r2r3IP Link ke R1 🌐—170.12.15.2/29 (ether1)170.12.30.2/29 (ether1)IP Link Antar-Router 🔄170.12.15.1/29 (ether2)170.12.30.1/29 (ether3)——IP LAN 🖥️—192.168.1.1/29 (ether2)192.168.2.1/29 (ether2)Remote Address EoIP 🎯—170.12.30.2170.12.15.2Tunnel ID 🔢—1010Nama Bridge 🌉—tunneleoiptunneleoip⚙️ Langkah 1: Konfigurasi Awal via CLI / Terminal1️⃣ Router 1 (Atas) 🔼Cuplikan kode/system identity set name=r1
/ip dhcp-client set [find interface=ether1] disabled=yes
/tool romon set enabled=yes

/ip address
add address=170.12.15.1/29 interface=ether2 comment="Link to R2"
add address=170.12.30.1/29 interface=ether3 comment="Link to R3"
2️⃣ Router 2 (Kiri Bawah) ↙️Cuplikan kode/system identity set name=r2
/tool romon set enabled=yes

/ip address
add address=170.12.15.2/29 interface=ether1 comment="Link to R1"
add address=192.168.1.1/29 interface=ether2 comment="LAN R2"

/interface eoip
add name=eoip-tunnel1 remote-address=170.12.30.2 tunnel-id=10

/interface bridge
add name=tunneleoip

/interface bridge port
add bridge=tunneleoip interface=ether1
add bridge=tunneleoip interface=eoip-tunnel1
3️⃣ Router 3 (Kanan Bawah) ↘️Cuplikan kode/system identity set name=r3
/tool romon set enabled=yes

/ip address
add address=170.12.30.2/29 interface=ether1 comment="Link to R1"
add address=192.168.2.1/29 interface=ether2 comment="LAN R3"

/interface eoip
add name=eoip-tunnel1 remote-address=170.12.15.2 tunnel-id=10

/interface bridge
add name=tunneleoip

/interface bridge port
add bridge=tunneleoip interface=ether1
add bridge=tunneleoip interface=eoip-tunnel1
🖱️ Langkah 2: Panduan Klik di Winbox (Visual / GUI)Buka Winbox & Atur Identitas + IP Address 🖥️Masuk ke menu System → Identity, ubah nama menjadi r1, r2, atau r3, lalu klik Apply → OK.Di R1, matikan DHCP client di ether1 bila aktif (IP → DHCP Client), dan aktifkan RoMON (Tools → RoMON → Enabled).Masuk ke IP → Addresses, klik tombol +, masukkan IP beserta prefix /29, pilih Interface yang sesuai, lalu klik Apply → OK.Buat EoIP Tunnel (di R2 & R3) 🚇Masuk ke Interfaces, buka tab EoIP Tunnel, klik +.Isi Remote Address (di R2 isi 170.12.30.2, di R3 isi 170.12.15.2), isi Tunnel ID = 10, lalu klik Apply → OK.Buat Bridge & Masukkan Port (di R2 & R3) 🌉Masuk ke Bridge, buka tab Bridge, klik +, beri nama tunneleoip, lalu klik Apply → OK.Pindah ke tab Ports, klik +, pilih Interface ether1 dan Bridge tunneleoip → Apply → OK.Klik + lagi untuk menambahkan interface EoIP (eoip-tunnel1 / eoip-out1) ke Bridge tunneleoip → Apply → OK.🧪 Langkah 3: Pengujian & Pengecekan (Ping & Verifikasi) 📡Buka New Terminal di Winbox lalu jalankan perintah berikut untuk mengecek koneksi:Cuplikan kode# Cek status EoIP (huruf R berarti Running)
/interface eoip print

# Cek status port di Bridge
/interface bridge port print

# Uji ping dari R2 ke IP link R3 & R1
/ping 170.12.30.2
/ping 170.12.15.1

# Uji ping dari R3 ke IP link R2 & R1
/ping 170.12.15.2
/ping 170.12.30.1
