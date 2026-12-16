# 2026-12-16 12:26:54 by RouterOS 7.20.8
# software id = Y16A-8X7S
#
# model = RB941-2nD
# serial number = HCB07J7DKFN
/interface wireless
set [ find default-name=wlan1 ] country=indonesia disabled=no nv2-security=\
    enabled ssid=SMAKOM15
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/ip pool
add name=dhcp_pool0 ranges=192.168.88.2-192.168.88.254
/queue type
add kind=pcq name=pcq-download pcq-classifier=dst-address pcq-rate=1M
add kind=pcq name=pcq-upload pcq-classifier=src-address pcq-rate=1M
/queue simple
add max-limit=5M/5M name=limit-lan queue=pcq-upload/pcq-download target=\
    192.168.88.0/24
/ip address
add address=192.168.88.1/24 interface=ether2 network=192.168.88.0
/ip dhcp-client
add interface=wlan1
/ip dhcp-server
add address-pool=dhcp_pool0 interface=ether2 name=dhcp1
/ip dhcp-server network
add address=192.168.88.0/24 dns-server=192.168.50.1,192.168.50.1,8.8.8.8 \
    gateway=192.168.88.1
/ip dns
set allow-remote-requests=yes servers=8.8.8.8
/ip firewall address-list
add address=detik.com list=blokir-web
/ip firewall filter
add action=drop chain=input dst-port=8291 protocol=tcp src-address=\
    !192.168.88.2
add action=log chain=input log-prefix="\"Ngeping\"" protocol=icmp
add action=drop chain=forward dst-address-list=blokir-web
/ip firewall nat
add action=masquerade chain=srcnat out-interface=wlan1
/system clock
set time-zone-name=Asia/Jakarta
/queue type add name=pcq-download kind=pcq pcq-rate=1M pcq-classifier=dst-address
/queue type add name=pcq-upload kind=pcq pcq-rate=1M pcq-classifier=src-address
/queue simple add name=limit-lan target=192.168.88.0/24 max-limit=5M/5M queue=pcq-upload/pcq-download
