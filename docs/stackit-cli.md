# STACKIT CLI sysext
This extension ships [stackit-cli](https://github.com/stackitcloud/stackit-cli).

## Usage

To include the `stackit-cli` system extension in your Flatcar Container Linux deployment and keep it updated automatically via `systemd-sysupdate`, add the following snippet to your Butane configuration:

```yaml
variant: flatcar
version: 1.0.0

storage:
  files:
    - path: /opt/extensions/stackit-cli/stackit-cli-v0.78.1-x86-64.raw
      mode: 0644
      contents:
        source: https://extensions.flatcar.org/extensions/stackit-cli-v0.78.1-x86-64.raw
    - path: /etc/sysupdate.stackit-cli.d/stackit-cli.conf
      contents:
        source: https://extensions.flatcar.org/extensions/stackit-cli.conf
    - path: /etc/sysupdate.d/noop.conf
      contents:
        source: https://extensions.flatcar.org/extensions/noop.conf
  links:
    - target: /opt/extensions/stackit-cli/stackit-cli-v0.78.1-x86-64.raw
      path: /etc/extensions/stackit-cli.raw
      hard: false
systemd:
  units:
    - name: systemd-sysupdate.timer
      enabled: true
    - name: systemd-sysupdate.service
      dropins:
        - name: stackit-cli.conf
          contents: |
            [Service]
            ExecStartPre=/usr/bin/sh -c "readlink --canonicalize /etc/extensions/stackit-cli.raw > /tmp/stackit-cli"
            ExecStartPre=/usr/lib/systemd/systemd-sysupdate -C stackit-cli update
            ExecStartPost=/usr/bin/sh -c "readlink --canonicalize /etc/extensions/stackit-cli.raw > /tmp/stackit-cli-new"
            ExecStartPost=/usr/bin/sh -c "if ! cmp --silent /tmp/stackit-cli /tmp/stackit-cli-new; then systemd-sysext refresh; fi"
```
