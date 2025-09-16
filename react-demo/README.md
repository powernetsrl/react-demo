# React Demo (Powernet)

Repository pronto con:
- Build via Vite
- Workflow GitHub Actions per creare un **Release** con `build.zip`
- Script **installer** per Linux/macOS e Windows

## Sviluppo locale
```bash
npm ci
npm run dev
```

## Build
```bash
npm run build
```

## Rilascio
Crea un tag:
```bash
git tag v1.0.0 && git push origin v1.0.0
```
oppure lancia manualmente il workflow "Build & Release React Demo" dalle Actions.

## Installazione automatica
### Linux/macOS
```bash
curl -fsSL https://raw.githubusercontent.com/powernetsrl/react-demo/main/scripts/install.sh | bash
```

### Windows (PowerShell)
```powershell
iwr -useb https://raw.githubusercontent.com/powernetsrl/react-demo/main/scripts/install.ps1 | iex
```

> Gli script scaricano il `build.zip` dall'ultimo Release e copiano i file in una cartella (static hosting).