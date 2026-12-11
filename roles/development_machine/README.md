Role Name
=========

Provision my development machine.

Requirements
------------

- [brew](https://brew.sh) on macOS.

Role Variables
--------------

- `development_machine_completions_path`: A path to install completions to. Should be included into
  fish's completion search path.
- `development_machine_local_bin_dir`: A directory executables will be installed to.

Tags
----

| Tag | Description |
| --- | --- |
| `configs` | Symlink config files and configure Ghostty on macOS. |
| `fedora` | Install packages and configure Fedora. |
| `fonts` | Install Nerd Fonts. |
| `linux_mint` | Install packages and configure Linux Mint. |
| `macos` | Install packages with Homebrew on macOS. |
| `packages` | Install all packages (macOS, deb, rpm and Cargo). |
| `shell` | Change the user's shell (Linux only). |
| `starship` | Install Starship using Cargo. |

Example: `ansible-playbook playbook.yml --tags fonts,shell`

Dependencies
------------

Example Playbook
----------------

```yaml
    - hosts: localhost
      roles:
         - development-machine
```

License
-------

BSD
