# Prerequisites

Minimum: 8 GB RAM, 4 CPU cores, 20 GB free disk, and an internet connection.

## macOS
- Install VS Code: `brew install --cask visual-studio-code`
- Install Git: `brew install git`
- Install Python: `brew install python@3.12`
- Install Docker Desktop: `brew install --cask docker`

## Ubuntu
- Install VS Code from https://code.visualstudio.com/
- `sudo apt-get update && sudo apt-get install -y git python3 python3-pip docker.io docker-compose-v2`
- Add your user to the Docker group only if your environment requires it; sign out and back in afterward.

## Windows
- Install VS Code and Git from their official installers.
- Install Python 3.12 from python.org and Docker Desktop with WSL 2.
- Run Bash examples from WSL or Git Bash.

Verify:

```bash
git --version
python3 --version
docker --version
curl --version
```
