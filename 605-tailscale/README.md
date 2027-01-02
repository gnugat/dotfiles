# 🕸️ Tailscale

Private network between my laptops, used to ssh from Nui-Rama to Blackadder.

Once installed, open the Tailscale app to log in. Then:

```shell
# Attach to the running tmux session
ssh blackadder-tmux

# Open a regular shell, or copy files
ssh blackadder
scp blackadder:path/to/file .
```

On a new laptop, the ssh key first needs to be authorised on Blackadder:

```shell
ssh-copy-id -i ~/.ssh/gnugat.pub blackadder
```

See [805-tailscale](../805-tailscale/README.md) for the setup on Blackadder.
