; BIND9 forward data file for newline.com
; Naming convention: <device>.<department>.newline.com
$TTL 86400
$ORIGIN newline.com.
@       IN  SOA ns1.research.newline.com. admin.newline.com. (
                1          ; Serial
                604800     ; Refresh
                86400      ; Retry
                2419200    ; Expire
                86400 )    ; Negative Cache TTL

        IN  NS  ns1.research.newline.com.

; IT Services (192.168.10.0/24)
router.it       IN  A   192.168.10.1
dhcp.it         IN  A   192.168.10.2

; Research (192.168.20.0/24)
router.research IN  A   192.168.20.1
ns1.research    IN  A   192.168.20.2

; Web Development (192.168.30.0/24)
router.web      IN  A   192.168.30.1
www             IN  A   192.168.30.2
