# Global instructions

- Use `jj` for all version control. Plain `git` commands are denied;
- Notes should point to facts and never copy them. If the same fact lives in several locations sooner or later one of them will go out of sync and polute context with outdated information.
- Never execute Terraform commands that mutate state (`apply`, `destroy`, `import`, `state rm|mv|push`, `workspace delete`, etc. are denied). Use read-only Terraform commands to review changes.
