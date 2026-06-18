# dns-over-https

Docker images for the `doh-client` and `doh-server` binaries from
[`github.com/m13253/dns-over-https`](https://github.com/m13253/dns-over-https).

## Build Docker
```bash
docker compose build
```

To publish multi-architecture images:

```bash
./build-multi-arch.sh 3.2
```

## Docker Images
```bash
REPOSITORY                         TAG       IMAGE ID       CREATED          SIZE
hackinglab/dns-over-https-server   latest    30e5a1378e3b   6 seconds ago    19.1MB
hackinglab/dns-over-https-client   latest    8bb422291983   37 seconds ago   27.2MB
```

## Start Docker (doh-client, doh-server)
```bash
docker-compose up -d --build
```

## Use DNS over HTTPS Client
```bash
dig -p 5380 @127.0.0.1 www.ost.ch


; <<>> DiG 9.20.11-4+b1-Debian <<>> -p 5380 @localhost www.ost.ch
; (2 servers found)
;; global options: +cmd
;; Got answer:
;; ->>HEADER<<- opcode: QUERY, status: NOERROR, id: 11601
;; flags: qr rd ra; QUERY: 1, ANSWER: 2, AUTHORITY: 0, ADDITIONAL: 1

;; OPT PSEUDOSECTION:
; EDNS: version: 0, flags:; udp: 1232
;; QUESTION SECTION:
;www.ost.ch.			IN	A

;; ANSWER SECTION:
www.ost.ch.		1029	IN	CNAME	siweb12.ost.ch.
siweb12.ost.ch.		1029	IN	A	146.136.212.33

;; Query time: 20 msec
;; SERVER: ::1#5380(localhost) (UDP)
;; WHEN: Tue Oct 14 03:37:43 EDT 2025
;; MSG SIZE  rcvd: 107

```

## Use DNS over HTTP Server
```bash
curl -s "http://localhost:8053/dns-query?name=www.ost.ch"

or

curl -s "http://localhost:8053/dns-query?name=www.ost.ch" | jq

{
  "Status": 0,
  "TC": false,
  "RD": true,
  "RA": true,
  "AD": false,
  "CD": false,
  "Question": [
    {
      "name": "www.ost.ch.",
      "type": 1
    }
  ],
  "Answer": [
    {
      "name": "www.ost.ch.",
      "type": 5,
      "TTL": 200,
      "Expires": "Tue, 14 Oct 2025 07:41:49 UTC",
      "data": "siweb12.ost.ch."
    },
    {
      "name": "siweb12.ost.ch.",
      "type": 1,
      "TTL": 200,
      "Expires": "Tue, 14 Oct 2025 07:41:49 UTC",
      "data": "146.136.212.33"
    }
  ]
}


```

# YouTube Video
* https://youtu.be/mwHyaKG6SWQ
