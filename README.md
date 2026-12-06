# acme-docker

`main` dalına her push, [acme-dns v2.0.2](https://github.com/acme-dns/acme-dns/tree/v2.0.2) tabanlı `linux/amd64` imajını `ghcr.io/syntaxbender/acme-docker:latest` etiketiyle yayınlar. GitHub Actions, GHCR için reponun `GITHUB_TOKEN` yetkisini kullanır.

İlk yayında GHCR paketi varsayılan olarak `Private` açılır. Anonim Podman pull için [Package settings](https://github.com/users/syntaxbender/packages/container/acme-docker/settings) sayfasından **Change visibility → Public** seçilir. [GitHub Packages dokümantasyonu](https://docs.github.com/en/packages/learn-github-packages/configuring-a-packages-access-control-and-visibility#configuring-visibility-of-packages-for-your-personal-account)

`quadlet-services` içindeki Quadlet tanımında kullanılacak imaj referansı:

```ini
Image=ghcr.io/syntaxbender/acme-docker:latest
```

acme-dns, yapılandırmasını `/etc/acme-dns/config.cfg` dosyasından okur. SQLite verisi için `/var/lib/acme-dns` dizini kullanılır. DNS portu konteyner içinde `53/tcp` ve `53/udp`, HTTP API portu ise `[api]` altında `port = "8080"` olarak tanımlanır. [Upstream yapılandırma referansı](https://github.com/acme-dns/acme-dns/blob/v2.0.2/config.cfg)
