---
name: secure-coding
description: "Secure coding rules that prevent the most common vulnerability classes: injection, broken access control, secrets and crypto misuse."
topics: [security, appsec, owasp, cwe, validation, crypto]
applies_to:
  languages: [Java, Kotlin, Go, Python, TypeScript, JavaScript, C#, Rust, PHP, Ruby]
budget_tokens: 1800
---

Concrete rules for writing code that handles untrusted input, identity, secrets and cryptography. Use them when
writing or changing a handler, a query, a file or process call, auth logic or anything that stores credentials.

## Sources and credits

Items are original writing by Brokspace contributors, licensed MIT like this repository; no text is copied from the sources.
Share-alike (CC BY-SA) sources are cited for ideas only.

- [OWASP Application Security Verification Standard (ASVS) 4.0/5.0](https://owasp.org/www-project-application-security-verification-standard/): CC BY-SA 4.0
- [OWASP Cheat Sheet Series](https://cheatsheetseries.owasp.org/): CC BY-SA 4.0
- [OWASP Top 10 (2021)](https://owasp.org/Top10/): CC BY-SA 4.0
- [MITRE CWE Top 25 Most Dangerous Software Weaknesses](https://cwe.mitre.org/top25/): CWE Terms of Use
