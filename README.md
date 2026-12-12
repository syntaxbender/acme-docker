# acme-docker

`main` dalına her push, [acme-dns v2.0.2](https://github.com/acme-dns/acme-dns/tree/v2.0.2) tabanlı `linux/amd64` imajını `ghcr.io/syntaxbender/acme-docker:latest` etiketiyle yayınlar. GitHub Actions, GHCR için reponun `GITHUB_TOKEN` yetkisini kullanır.

İlk yayında GHCR paketi varsayılan olarak `Private` açılır. Anonim Podman pull için [Package settings](https://github.com/users/syntaxbender/packages/container/acme-docker/settings) sayfasından **Change visibility → Public** seçilir. [GitHub Packages dokümantasyonu](https://docs.github.com/en/packages/learn-github-packages/configuring-a-packages-access-control-and-visibility#configuring-visibility-of-packages-for-your-personal-account)

`quadlet-services` içindeki Quadlet tanımında kullanılacak imaj referansı:

```ini
Image=ghcr.io/syntaxbender/acme-docker:latest
```

Yeni kurulumlarda bu üç ortam değişkenini Quadlet'in okuduğu
`~/containers/acme-dns/acme-dns.env` dosyasına yaz:

```dotenv
ACME_DNS_DOMAIN=auth.example.com
ACME_DNS_NSNAME=ns-acme.example.com
ACME_DNS_NSADMIN=postmaster.example.com
```

Başlangıç betiği yapılandırmayı konteynerin yazılabilir `/tmp` dizininde
oluşturur. Var olan bir `/etc/acme-dns/config.cfg` dosyasıyla çalışmak için
üç değişkeni de boş bırak. SQLite verisini `/var/lib/acme-dns` dizinine bağlanan
kalıcı hacimde tut. DNS içeride `53/tcp` ve `53/udp`, HTTP API ise `8080/tcp`
kullanır. [Upstream yapılandırma referansı](https://github.com/acme-dns/acme-dns/blob/v2.0.2/config.cfg)
