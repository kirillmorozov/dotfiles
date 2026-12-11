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
| `deb` | Install deb packages (Linux Mint). |
| `fedora` | Same as `rpm`, limited to Fedora. |
| `fonts` | Install Nerd Fonts. |
| `linux_mint` | Same as `deb`, limited to Linux Mint. |
| `linux` | Install packages on Linux (`deb` and `rpm` distributions). |
| `macos` | Install packages with Homebrew on macOS. |
| `packages` | Install all packages (macOS, deb, rpm and Cargo). |
| `rpm` | Install rpm packages (Fedora). |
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
