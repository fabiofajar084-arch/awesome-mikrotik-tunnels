MikroTik Tunnel adalah fitur pada sistem operasi RouterOS yang memungkinkan pembuatan jalur komunikasi terenkapsulasi (dan sering kali terenkripsi) antar jaringan atau perangkat melalui jaringan publik seperti internet 🌐🔗. Dengan tunneling, dua atau lebih jaringan terpisah dapat saling terhubung seolah berada dalam satu jaringan lokal atau jalur privat yang aman.

🧩 Jenis-Jenis Tunnel Populer di MikroTik
Layer 2 (L2) Tunnel — Menyamakan Broadcast Domain / LAN

EoIP (Ethernet over IP) 🔌: Protokol khas MikroTik untuk menghubungkan dua router L2 seolah terhubung kabel langsung (bisa di-bridge dengan Ethernet/VLAN).

BCP (Bridge Control Protocol) 🌉: Umum dipakai di tunnel PPP (seperti PPPoE/L2TP) untuk menjembatani trafik Layer 2.

Layer 3 (L3) Tunnel & VPN — Routing Antar Jaringan / Remote Access

WireGuard ⚡: Protokol VPN modern yang ringan, cepat, dan aman (tersedia di RouterOS v7).

IPsec 🛡️: Standar keamanan tinggi untuk enkripsi trafik site-to-site maupun remote access.

GRE & IPIP 🛤️: Tunnel L3 yang sederhana dan cepat untuk meneruskan paket IP (sering dipadukan dengan IPsec untuk enkripsi).

OVPN (OpenVPN), L2TP, & SSTP 🔐: Populer untuk koneksi remote access dari laptop/HP ke jaringan kantor atau rumah.

ZeroTier 🌍: Jaringan overlay virtual untuk menghubungkan perangkat lintas NAT/jaringan dengan mudah.

💡 Fungsi & Kegunaan Utama
Menghubungkan Cabang / Site-to-Site 🏢↔️🏢: Menghubungkan kantor pusat, cabang, gudang, atau router rumah secara privat.

Akses Jarak Jauh / Remote Access 💻📱: Mengakses server, CCTV, Winbox/SSH, atau resource lokal dari luar jaringan secara aman.

Melewati Batasan NAT / IP Dinamis 🔄: Membantu komunikasi antar perangkat yang berada di balik NAT atau IP publik dinamis.

Keamanan Trafik 🔒: Melindungi data saat melewati jaringan publik agar tidak mudah disadap.
