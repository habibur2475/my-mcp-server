<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ১৯ | Preserved verbatim -->

১৯. সিকিউরিটি ও প্রাইভেসি
OWASP Top 10: Input Validation, Parameterized Query, Output Encoding, CSRF/XSS Protection, CSP, Secure Cookie (HttpOnly, SameSite)।
Credentials/MFA/refresh tokens: Google Cloud Identity Platform (never in app DB); Secrets: GCP Secret Manager; GKE Workload Identity + GitHub OIDC federation (no long-lived keys), least-privilege IAM; Encryption: TLS 1.3 (Transit), AES-256 (At Rest), Sensitive Field Encryption (NID, Bank Info)।
WAF + DDoS Protection, Bot Detection, Captcha (Turnstile), Brute-force Lockout।
File Upload: Type/Size Whitelist, Virus Scan, সব ফাইল আলাদা ডোমেইন থেকে সার্ভ।
Payment: Tokenization, Webhook Signature Verify, PCI-DSS Scope কমানো।
Privacy: consent, data minimization, access/export/correction/deletion and audit workflows per the counsel-approved market matrix; GDPR-style is not a claim of applicability (§37.5)।
Dependency Scan (Dependabot, Trivy), SAST/DAST, Regular Penetration Test, Bug Bounty (পরে)।
