# Security Policy

**Starship** is developed and maintained by **Pixelated**. We take security, user privacy, and the protection of our users seriously.

We appreciate responsible security research and encourage anyone who discovers a potential vulnerability to report it so that it can be investigated and addressed.

## Supported Versions

Security updates are prioritized for actively maintained releases.

| Version | Security Support |
|---|---|
| Latest stable release | Supported |
| Previous releases | Best effort |
| Beta / Preview releases | Best effort |
| Discontinued releases | Not supported |

Users are encouraged to keep Starship updated to the latest stable release whenever possible.

## Reporting a Vulnerability

**Please do not publicly disclose security vulnerabilities through GitHub Issues, Discussions, or Pull Requests.**

If you discover a potential security vulnerability, report it privately to the Starship maintainers.

When submitting a report, please include:

- A clear description of the vulnerability.
- The affected Starship version.
- The operating system and version.
- Steps to reproduce the issue.
- The potential security impact.
- Screenshots, logs, or proof-of-concept material, if available.

Please provide enough information for the maintainers to understand and reproduce the issue.

### Reporting Channels

Use GitHub's private vulnerability reporting feature if it is enabled for the repository:

https://github.com/Pixelated2026/Starship/security/advisories/new

If private vulnerability reporting is unavailable, contact the Pixelated maintainers through an appropriate private communication channel.

## Responsible Disclosure

We ask security researchers to:

- Give maintainers reasonable time to investigate and resolve reported vulnerabilities.
- Avoid publicly sharing vulnerability details before a fix is available.
- Avoid accessing, modifying, or deleting other people's data.
- Avoid disrupting services or compromising user devices.
- Only test systems and software that they are authorized to investigate.

We appreciate responsible disclosure and will make reasonable efforts to work with security researchers throughout the process.

## Security Response Process

When a vulnerability is reported, the maintainers aim to:

1. **Acknowledge:** Confirm receipt of the report.
2. **Investigate:** Assess the vulnerability and determine its severity.
3. **Reproduce:** Attempt to verify the reported behavior.
4. **Resolve:** Develop and test an appropriate fix.
5. **Release:** Publish a security update when appropriate.
6. **Disclose:** Publish relevant security information after a fix is available.

Response and resolution times may vary depending on severity, complexity, and available maintenance resources.

## Security Expectations

Contributions to Starship must follow basic security practices.

### Code Security

- Avoid introducing unnecessary security risks.
- Validate and sanitize untrusted input.
- Handle files and directories safely.
- Avoid executing untrusted code.
- Do not expose sensitive information in application logs.
- Keep dependencies reasonably up to date.
- Avoid hardcoded credentials, tokens, or private keys.

### User Privacy

Starship should respect user privacy.

Contributions must not introduce:

- Unauthorized data collection.
- Hidden tracking or surveillance.
- Unnecessary transmission of personal information.
- Unauthorized access to user files.
- Undisclosed background network activity.

Any functionality involving user data or network communication should be transparent and implemented responsibly.

### Dependency Security

Third-party dependencies should be obtained from trusted sources.

Contributors should:

- Avoid unnecessary dependencies.
- Check dependency licenses.
- Prefer maintained and reputable packages.
- Address known vulnerabilities in dependencies.
- Avoid introducing packages with suspicious or malicious behavior.

## Security Updates

Security fixes may be released as:

- Regular application updates.
- Emergency patches.
- Updated installation packages.
- Security advisories on GitHub.

Users should install updates from official Starship and Pixelated distribution channels.

## Scope

This policy applies to:

- Starship desktop applications.
- Official installation and update scripts.
- Official project repositories.
- Officially maintained project components and distribution infrastructure.

Third-party modifications, unofficial builds, and unrelated external services are outside the direct scope of this policy.

## Recognition

We appreciate security researchers and contributors who responsibly help improve Starship's security.

Recognition may be provided in release notes or security advisories, with the researcher's permission.

## Contact

**Project:** Starship  
**Organization:** Pixelated  
**GitHub:** https://github.com/Pixelated2026/Starship  
**Security Reporting:** https://github.com/Pixelated2026/Starship/security/advisories/new

---

**Starship**  
A project by **Pixelated**  
Free and open source forever.
