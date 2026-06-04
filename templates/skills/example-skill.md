# Example Skill: Deploy Telegram Bot

## Metadata
- **Name:** deploy-telegram-bot
- **Version:** 1.0.0
- **Author:** Your Name
- **Description:** Deploy a new Telegram bot with Hermes Agent

## Trigger
User wants to deploy a new Telegram bot

## Prerequisites
- Hermes Agent installed
- Telegram bot token (from @BotFather)
- Server with systemd support

## Steps

### 1. Get Bot Token
```bash
# Talk to @BotFather on Telegram
# /newbot
# Follow instructions
# Save the token
```

### 2. Configure Hermes
```bash
# Edit config.yaml
nano ~/.hermes/config.yaml

# Add bot token:
# telegram:
#   bot_token: "YOUR_TOKEN"
#   allowed_users:
#     - "YOUR_USER_ID"
```

### 3. Install Gateway
```bash
hermes gateway install
```

### 4. Enable Linger (for headless servers)
```bash
sudo loginctl enable-linger $USER
```

### 5. Start Gateway
```bash
hermes gateway start
```

### 6. Verify
```bash
hermes gateway status
```

## Expected Output
```
● hermes-gateway.service - Hermes Agent Gateway
   Active: active (running)
   Memory: 150M
```

## Pitfalls
- **Bot token exposed:** Never commit to git or share in chat
- **Linger not enabled:** Service won't survive logout
- **Wrong user ID:** Bot won't respond to messages

## Verification
- [ ] Bot responds to messages
- [ ] Gateway status shows active
- [ ] No errors in logs

## Related Skills
- `setup-hermes-agent`
- `configure-llm-provider`

## Tags
- telegram
- bot
- deployment
- setup
