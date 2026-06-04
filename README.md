# 🤖 AI Agent Toolkit

> Template & toolkit untuk membuat AI Agent yang smart, personalized, dan powerful menggunakan [Hermes Agent](https://hermes-agent.nousresearch.com/).

## ✨ Features

- 📝 **SOUL.md Template** — Define agent personality, tone & boundaries
- ⚙️ **Config Template** — Ready-to-use Hermes configuration
- 🛡️ **Safety Tracks** — Built-in security for crypto, data & resources
- 🧠 **Memory System** — Smart context management across sessions
- 🔧 **Skills Framework** — Reusable procedures for common tasks
- 🚀 **Quick Setup** — Get your agent running in minutes

## 📁 Project Structure

```
ai-agent-toolkit/
├── README.md                 # This file
├── LICENSE                   # MIT License
├── templates/
│   ├── SOUL.md              # Agent persona template
│   ├── config.yaml          # Hermes config template
│   └── skills/
│       └── example-skill.md # Example skill template
├── examples/
│   ├── crypto-agent.md      # Crypto-focused agent setup
│   ├── devops-agent.md      # DevOps-focused agent setup
│   └── creative-agent.md    # Creative-focused agent setup
└── scripts/
    └── quick-setup.sh       # Automated setup script
```

## 🚀 Quick Start

### 1. Install Hermes Agent

```bash
curl -fsSL https://hermes-agent.nousresearch.com/install.sh | bash
```

### 2. Clone This Toolkit

```bash
git clone https://github.com/YOUR_USERNAME/ai-agent-toolkit.git
cd ai-agent-toolkit
```

### 3. Setup Your Agent

```bash
# Copy template to Hermes directory
cp templates/SOUL.md ~/.hermes/SOUL.md
cp templates/config.yaml ~/.hermes/config.yaml

# Edit with your details
nano ~/.hermes/SOUL.md
nano ~/.hermes/config.yaml
```

### 4. Start Your Agent

```bash
hermes gateway install
hermes gateway start
```

## 📝 SOUL.md — Agent Personality

SOUL.md defines your agent's "soul":

| Component | Purpose |
|-----------|---------|
| **Identity** | Name, role, relationship with user |
| **Communication** | Tone, language, emoji usage |
| **Traits** | Personality characteristics |
| **Autonomy** | What agent can/cannot do |
| **Boundaries** | Non-negotiable rules |
| **Safety Tracks** | Security measures |
| **Memory Rules** | What to remember/forget |

### Example: Mirror Question

```markdown
> Mirror question: **"Can the user execute this right now?"**
> If not → rewrite before sending.
```

### Example: Conditional Traits

```markdown
- If user types fast/short → reply fast/short
- If user shares preference → save to memory
- If user frustrated → simplify, give 1 option
- If user delegates fully → execute immediately
```

## ⚙️ Config Template

The config template includes:

- **Provider setup** — Xiaomi MiMo, NVIDIA NIM, OpenRouter
- **Telegram integration** — Bot token & allowed users
- **Fallback chain** — Primary → Secondary → Tertiary models
- **Tool permissions** — Terminal, browser, file access

## 🛡️ Safety Tracks

Built-in security for:

### Crypto Operations
- ❌ Never log private keys / seed phrases
- ✅ Simulate transactions before execute
- ✅ Verify contract addresses
- ✅ Check gas fees

### Data Security
- ❌ Never echo passwords in terminal
- ✅ Backup config before modify
- ✅ Verify files before overwrite

### Resource Management
- ✅ Check disk/RAM/CPU before major deploys
- ✅ Cleanup temporary files
- ✅ Stop idle containers/services

## 🧠 Memory System

Three types of persistent storage:

| Type | Use For | Example |
|------|---------|---------|
| **Memory** | Stable facts | User preferences, environment |
| **Skills** | Reusable procedures | Setup workflows, debug steps |
| **Session Search** | Past conversations | Task history, context recall |

## 🔧 Skills Framework

Create reusable skills for common tasks:

```markdown
# Skill: Setup New Bot

## Trigger
User wants to deploy a new Telegram bot

## Steps
1. Create bot via @BotFather
2. Get bot token
3. Configure in config.yaml
4. Install gateway
5. Start service

## Pitfalls
- Bot token must be kept secret
- Enable linger for headless servers
```

## 📚 Examples

### Crypto Agent
See [examples/crypto-agent.md](examples/crypto-agent.md) for a DeFi-focused setup.

### DevOps Agent
See [examples/devops-agent.md](examples/devops-agent.md) for infrastructure management.

### Creative Agent
See [examples/creative-agent.md](examples/creative-agent.md) for content creation.

## 🤝 Contributing

1. Fork the repository
2. Create your branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- [Hermes Agent](https://hermes-agent.nousresearch.com/) — The AI agent framework
- [Nous Research](https://nousresearch.com/) — AI research company
- [SOUL.md Specification](https://hermes-agent.nousresearch.com/docs/soul) — Official docs

## 📞 Support

- 📖 [Hermes Documentation](https://hermes-agent.nousresearch.com/docs)
- 💬 [GitHub Issues](https://github.com/YOUR_USERNAME/ai-agent-toolkit/issues)
- 🐦 [Twitter](https://twitter.com/YOUR_USERNAME)

---

**Made with ❤️ for the AI Agent community**
