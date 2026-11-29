# kube-vm-builder

Standalone Docker → ext4 image builder and signer for
[kube-vm](https://github.com/thebsdbox/kube-vm). It runs as a separate,
privileged daemon behind a private Unix socket and has no imports from kube-vm;
kube-vm consumes `pkg/client`, `pkg/config` and `pkg/protocol` from this module.

## Build

```sh
make build            # bin/kube-vm-builder
make install          # PREFIX=/usr/local by default
go install github.com/thebsdbox/kube-vm-builder/cmd/kube-vm-builder@latest
```

## Test

```sh
sudo make test
```

Several tests create private workspaces under the nearest root-owned,
non-group/other-writable ancestor of the checkout, so run the suite as root
(or from a checkout below such a directory).

## Run

```sh
sudo bin/kube-vm-builder serve --config /etc/kube-vm/config.json
```

A systemd unit is provided in `deploy/systemd/kube-vm-builder.service`; it is
`PartOf=kube-vm.target`, which ships with kube-vm. See the kube-vm
[image how-to](https://github.com/thebsdbox/kube-vm/blob/main/docs/web/howto-images.html)
and [configuration](https://github.com/thebsdbox/kube-vm/blob/main/docs/configuration.md)
docs for the shared `/etc/kube-vm/config.json` layout.
