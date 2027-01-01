# Security

Use a private GitHub vulnerability report if available. Do not publish session cookies, PINs, engine tokens, cloud identifiers, saves or private keys. For a public issue use synthetic data only. Rotate the pairing secret if exposed. An exposed engine token requires replacing the local configuration as well.

The gateway grants paired browsers the editor capabilities of the Windows user. It does not isolate users or provide a hosted multi-account service. Use loopback or a restricted tailnet where possible. HTTP on a LAN exposes the pairing exchange to the network. Public HTTPS is for experienced operators who manage DNS, trusted certificates, firewall scope, access restrictions, updates and renewal. No independent security audit has been performed.
