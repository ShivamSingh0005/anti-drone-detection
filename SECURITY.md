# Security Policy

## Supported Versions

We release patches for security vulnerabilities. Which versions are eligible for receiving such patches depends on the CVSS v3.0 Rating:

| Version | Supported          |
| ------- | ------------------ |
| 1.0.x   | :white_check_mark: |

## Reporting a Vulnerability

If you discover a security vulnerability, please send an email to shivamjsingh2112@gmail.com with:

1. **Description** of the vulnerability
2. **Steps to reproduce** the issue
3. **Potential impact** of the vulnerability
4. **Suggested fix** (if you have one)

### What to expect:

- **Response time**: Within 48 hours
- **Initial assessment**: Within 7 days
- **Fix deployment**: Depending on severity
  - Critical: Within 24-48 hours
  - High: Within 7 days
  - Medium: Within 30 days
  - Low: Next release cycle

## Security Best Practices

When using this system:

### Authentication
- Always use strong passwords
- Implement two-factor authentication when possible
- Rotate access tokens regularly
- Never commit `.env` files with credentials

### Network Security
- Run backend API behind firewall
- Use HTTPS in production
- Implement rate limiting
- Monitor for unusual activity

### Data Protection
- Encrypt sensitive data at rest
- Use secure communication channels
- Regularly backup detection logs
- Implement access controls

### Camera/Sensor Security
- Change default passwords
- Update firmware regularly
- Restrict network access
- Use VPN for remote access

### Model Security
- Verify model integrity
- Secure model storage
- Monitor for adversarial attacks
- Implement model versioning

## Disclosure Policy

- **Private disclosure**: Security issues are handled privately until patched
- **Public disclosure**: After fix deployment, we publish security advisories
- **Credit**: Security researchers are credited (with permission)

## Security Features

This system includes:
- ✅ Input validation
- ✅ SQL injection protection
- ✅ XSS prevention
- ✅ CSRF tokens
- ✅ Rate limiting
- ✅ Authentication middleware
- ✅ Error handling
- ✅ Logging & monitoring

## Compliance

This system is designed for:
- Legitimate security and surveillance use
- Compliance with local laws and regulations
- Respect for privacy rights
- Authorized monitoring only

## Contact

For security concerns: shivamjsingh2112@gmail.com

For general inquiries: Open an issue on GitHub
