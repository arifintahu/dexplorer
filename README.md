<div align="center">
  <h1 align="center">🚀 Dexplorer</h1>

  <p align="center">
    <strong>Disposable Cosmos-based Blockchain Explorer</strong>
    <br />
    A lightweight, real-time blockchain explorer for Cosmos SDK chains
    <br />
    <br />
    <a href="#demo">View Demo</a>
    ·
    <a href="https://github.com/arifintahu/dexplorer/issues">Report Bug</a>
    ·
    <a href="https://github.com/arifintahu/dexplorer/issues">Request Feature</a>
  </p>

  <p align="center">
    <a href="https://github.com/arifintahu/dexplorer/blob/main/LICENSE">
      <img src="https://img.shields.io/github/license/arifintahu/dexplorer.svg" alt="License" />
    </a>
    <a href="https://github.com/arifintahu/dexplorer/actions/workflows/ci.yml">
      <img src="https://github.com/arifintahu/dexplorer/actions/workflows/ci.yml/badge.svg" alt="CI Status" />
    </a>
    <a href="https://github.com/arifintahu/dexplorer/deployments/activity_log">
      <img src="https://vercelbadge.vercel.app/api/arifintahu/dexplorer" alt="Vercel Deploy" />
    </a>
    <a href="https://github.com/arifintahu/dexplorer/pkgs/container/dexplorer">
      <img src="https://img.shields.io/github/v/release/arifintahu/dexplorer?logo=docker&logoColor=white&label=docker&color=2496ED" alt="Docker Image" />
    </a>
    <a href="https://github.com/arifintahu/dexplorer/graphs/contributors">
      <img src="https://img.shields.io/github/contributors/arifintahu/dexplorer" alt="Contributors" />
    </a>
    <a href="https://github.com/arifintahu/dexplorer/stargazers">
      <img src="https://img.shields.io/github/stars/arifintahu/dexplorer" alt="Stars" />
    </a>
    <a href="https://github.com/arifintahu/dexplorer/network/members">
      <img src="https://img.shields.io/github/forks/arifintahu/dexplorer" alt="Forks" />
    </a>
  </p>
</div>

## 📋 Table of Contents

- [About](#about)
- [Demo](#demo)
- [Features](#features)
- [Tech Stack](#tech-stack)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Configuration](#configuration)
- [Docker & Local Chains](#docker--local-chains)
- [Usage](#usage)
- [Project Structure](#project-structure)
- [Contributing](#contributing)
- [FAQ](#faq)
- [License](#license)
- [Contributors](#contributors)

## 🌟 About

**Dexplorer** is a disposable, lightweight blockchain explorer specifically designed for Cosmos-based blockchains. Unlike traditional explorers that require backend infrastructure and databases, Dexplorer operates entirely as a frontend application, connecting directly to any Cosmos SDK chain using only WebSocket RPC connections.

This makes it perfect for:

- 🔧 **Development**: Quick exploration during chain development
- 🧪 **Testing**: Instant setup for testnets and local chains
- 📊 **Monitoring**: Real-time blockchain data visualization
- 🚀 **Deployment**: Zero backend infrastructure required

## 🎬 Demo

### Screenshots

#### 🏠 Home Dashboard

![Dexplorer Home Dashboard](./public/dexplorer2.jpeg)
_Real-time blockchain explorer dashboard showing chain statistics, latest blocks, and transactions_

#### 🔗 Connect to Blockchain

![Connect to Blockchain](./public/dexplorer1.jpeg)
_Simple connection interface to connect to any Cosmos SDK RPC endpoint_

### Live Demo

🌐 **[Try Dexplorer Live](https://dexplorer.arifintahu.com)**

_Connect to any Cosmos RPC endpoint and start exploring!_

## ✨ Features

- 🔗 **Universal Connectivity**: Connect to any Cosmos-based RPC endpoint
- 📊 **Real-time Dashboard**: Monitor chain activity with live updates via WebSocket
- 🔔 **Live Subscriptions**: Subscribe to latest blocks and transactions
- 🔍 **Powerful Search**: Find blocks, transactions, and accounts instantly
- 👥 **Validator Insights**: Browse active validators with real uptime, commission, and voting power
- 🗳️ **Governance**: Explore proposals and voting results
- ⚙️ **Chain Parameters**: View blockchain configuration and parameters
- 🌉 **IBC Transfers**: Track cross-chain transfers with converted amounts and channel data
- 📱 **Responsive Design**: Works seamlessly on desktop and mobile
- 🎨 **Modern UI**: Clean, intuitive interface with dark/light themes and smooth animations
- ♿ **Accessible**: WCAG 2.1 AA compliant — keyboard navigable, screen-reader friendly, respects reduced motion
- 🌍 **i18n Ready**: Built on i18next, currently shipping English
- ⚡ **Zero Backend**: No database or server infrastructure needed

## 🛠️ Tech Stack

### Frontend Core

- **React 18** - Modern React with hooks and concurrent features
- **TypeScript** - Type-safe development
- **Vite** - Lightning-fast build tool and dev server
- **Tailwind CSS** - Utility-first CSS framework

### State & Data Management

- **Redux Toolkit** - Global application state
- **Zustand** - Lightweight state management
- **TanStack Query** - Server state management and caching
- **React Router** - Client-side routing

### Blockchain Integration

- **CosmJS** - Cosmos SDK JavaScript library (@cosmjs/stargate, @cosmjs/tendermint-rpc)
- **WebSocket RPC** - Real-time blockchain data streaming
- **Protobuf** - Message encoding/decoding

### UI Components & UX

- **Framer Motion** - Smooth animations and transitions
- **React Icons** - Modern icon set
- **Sonner** - Toast notifications

### Development & Quality Assurance

- **Vitest** - Blazing fast unit test framework
- **React Testing Library** - Component testing
- **ESLint** - Code linting
- **Prettier** - Code formatting
- **Husky & Lint-staged** - Git hooks for code quality
- **Vercel** - Deployment platform

## 📋 Prerequisites

Before running Dexplorer, ensure you have:

- **Node.js** (v22.0.0 or higher)
- **pnpm** (v8.0.0 or higher) - _Recommended package manager_
- **Git** - For cloning the repository

## 🚀 Installation

### Quick Start

```bash
# Clone the repository
git clone https://github.com/arifintahu/dexplorer.git

# Navigate to project directory
cd dexplorer

# Install dependencies
pnpm install

# Start development server
pnpm dev
```

### Alternative Installation Methods

#### Using npm

```bash
npm install
npm run dev
```

#### Using yarn

```bash
yarn install
yarn dev
```

### Production Build

```bash
# Build for production
pnpm build

# Preview production build
pnpm preview
```

### Running Tests

```bash
# Run unit tests
pnpm test

# Run type check
pnpm check
```

## ⚙️ Configuration

### Bypass Mode (Auto-Connect)

Dexplorer can be configured to automatically connect to a specific blockchain RPC endpoint, bypassing the connection screen. This is useful for deployments targeting a specific chain.

Set the following environment variables:

- `RPC_ADDRESS`: The WebSocket RPC endpoint URL (e.g., `https://rpc.cosmos.nodestake.org`)
- `CHAIN_NAME`: (Optional) Display name for the chain

**Example usage:**

```bash
# Run with bypass mode
RPC_ADDRESS="https://rpc.cosmos.nodestake.org" CHAIN_NAME="Cosmos Hub" pnpm dev
```

When these variables are set:

1. The application will automatically connect to the specified `RPC_ADDRESS`.
2. The connection screen will be skipped.
3. The "Connect" and "Disconnect" buttons in the navigation bar will be hidden.
4. The `CHAIN_NAME` (if provided) will be displayed in the navigation bar.
5. The endpoint is locked: the RPC switcher cannot be opened and `/connect` redirects to the dashboard.

`RPC_ADDRESS` / `CHAIN_NAME` are read at build time. The Docker image sets bypass mode at container
start instead (see below); when both are present, the Docker values win.

## 🐳 Docker & Local Chains

Developing a Cosmos SDK chain? Run Dexplorer as one more service next to your local node. The image
is [nginx](https://nginx.org) serving the static build; at start it writes `/config.js` from
environment variables and the app connects in bypass mode.

### Quick start

Run Dexplorer next to a single-validator [simapp](https://github.com/cosmos/cosmos-sdk/tree/main/simapp)
chain with the example compose file:

```sh
docker compose -f examples/docker-compose.yml up -d
```

Open [http://localhost:4100](http://localhost:4100). To use your own chain, replace the `chain`
service with your node and keep the `dexplorer` service:

```yaml
services:
  dexplorer:
    image: ghcr.io/arifintahu/dexplorer:latest
    ports:
      - '4100:80'
    environment:
      DEXPLORER_RPC_ADDRESS: http://localhost:26657
      DEXPLORER_CHAIN_NAME: My Local Chain
```

Or with `docker run`:

```sh
docker run --rm -p 4100:80 \
  -e DEXPLORER_RPC_ADDRESS=http://localhost:26657 \
  -e DEXPLORER_CHAIN_NAME="My Local Chain" \
  ghcr.io/arifintahu/dexplorer:latest
```

### Variables

| Variable                | Required | Description                                                         |
| ----------------------- | -------- | ------------------------------------------------------------------- |
| `DEXPLORER_RPC_ADDRESS` | yes      | CometBFT RPC URL (`http(s)://` or `ws(s)://`). Enables bypass mode. |
| `DEXPLORER_CHAIN_NAME`  | no       | Name shown in the navigation bar.                                   |

Without `DEXPLORER_RPC_ADDRESS`, the image serves the normal connect screen. An invalid value is
logged and treated as unset. The config is regenerated on every start, so change a variable and
restart the container to point it elsewhere.

### Node requirements

- **Reachable from the browser.** The RPC is called by your browser, not the container, so use an
  address the host can reach (`http://localhost:26657`), not the compose service name.
- **Listen on all interfaces** inside a container: `laddr = "tcp://0.0.0.0:26657"` in `config.toml`.
- **CORS** for the peer count (an HTTP call): `cors_allowed_origins = ["*"]` in `config.toml`. Everything
  else goes over the websocket and works without it.

[`examples/local-chain.sh`](examples/local-chain.sh) shows these settings for `simd`.

<details>
<summary><strong>Build the image yourself</strong></summary>

```sh
docker build -t dexplorer:dev .
docker run --rm -p 4100:80 -e DEXPLORER_RPC_ADDRESS=http://localhost:26657 dexplorer:dev
```

The image builds without `RPC_ADDRESS` baked in, so a local `.env` never leaks into it.

</details>

## 📖 Usage

### Basic Usage

1. **Start the Application**

   ```bash
   pnpm dev
   ```

   Open [http://localhost:5173](http://localhost:5173) in your browser

2. **Connect to a Blockchain**
   - Enter a Cosmos RPC endpoint (e.g., `https://rpc.cosmos.nodestake.org`)
   - Click "Connect" to establish connection

3. **Explore the Blockchain**
   - View the dashboard for chain overview
   - Search for specific blocks, transactions, or accounts
   - Browse validators and governance proposals

## 📁 Project Structure

```
dexplorer/
├── public/                 # Static assets
├── src/
│   ├── assets/             # Images and global styles
│   ├── components/         # UI Components
│   │   ├── AccountDetail/  # Account-related components
│   │   ├── Connect/        # Connection screen components
│   │   ├── Home/           # Dashboard components
│   │   ├── Layout/         # App layout (Sidebar, TopNavigation)
│   │   ├── ProposalDetail/ # Governance proposal components
│   │   └── ui/             # Generic UI primitives (Button, CopyText, etc.)
│   ├── encoding/           # Protobuf/Amino encoding utilities
│   ├── hooks/              # Custom React hooks (useBlock, useTx, etc.)
│   ├── lib/                # Shared libraries and utilities
│   ├── locales/            # i18n translation files
│   ├── pages/              # Route page components
│   ├── rpc/                # RPC client management
│   ├── store/              # Redux & Zustand stores
│   ├── theme/              # Theme configuration (colors, providers)
│   ├── utils/              # Helper functions
│   └── main.tsx            # Application entry point
├── package.json            # Dependencies and scripts
├── tailwind.config.js      # Tailwind CSS configuration
├── tsconfig.json           # TypeScript configuration
└── vite.config.ts          # Vite configuration
```

## 🤝 Contributing

We welcome contributions from the community! Here's how you can help:

### Development Workflow

1. **Fork the Repository**

   ```bash
   # Fork on GitHub, then clone your fork
   git clone https://github.com/YOUR_USERNAME/dexplorer.git
   ```

2. **Create a Feature Branch**

   ```bash
   git checkout -b feature/amazing-feature
   ```

3. **Make Your Changes**
   - Follow the existing code style
   - Add tests for new features
   - Update documentation as needed

4. **Test Your Changes**

   ```bash
   pnpm test
   pnpm build
   ```

5. **Commit and Push**

   ```bash
   git commit -m 'Add amazing feature'
   git push origin feature/amazing-feature
   ```

6. **Create a Pull Request**
   - Describe your changes clearly
   - Link any related issues
   - Wait for review and feedback

### Code Style Guidelines

- Use **TypeScript** for all new code
- Follow **ESLint** and **Prettier** configurations
- Write **descriptive commit messages**
- Add **JSDoc comments** for complex functions
- Ensure **responsive design** for UI changes

### Reporting Issues

Found a bug? Have a feature request?

1. Check existing [issues](https://github.com/arifintahu/dexplorer/issues)
2. Create a new issue with detailed description
3. Include steps to reproduce (for bugs)
4. Add relevant labels

### Community Requests

- 💡 **Your Ideas**: [Suggest features](https://github.com/arifintahu/dexplorer/issues/new?template=feature_request.md)

## ❓ FAQ

### General Questions

**Q: What makes Dexplorer different from other blockchain explorers?**
A: Dexplorer is frontend-only, requiring no backend infrastructure. It connects directly to RPC endpoints, making it perfect for development and testing environments.

**Q: Can I use Dexplorer with my local blockchain?**
A: Yes! Simply point it to your local RPC endpoint (usually `http://localhost:26657`).

**Q: Is Dexplorer compatible with all Cosmos SDK chains?**
A: Dexplorer works with any Cosmos SDK chain that exposes standard RPC endpoints.

## 📄 License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

```
MIT License

Copyright (c) 2024 Arifin Tahu

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.
```

## 👥 Contributors

Thanks to all the amazing people who have contributed to this project:

<div align="center">
  <a href="https://github.com/arifintahu/dexplorer/graphs/contributors">
    <img src="https://contrib.rocks/image?repo=arifintahu/dexplorer" alt="Contributors" />
  </a>
</div>

### Core Team

- **[@arifintahu](https://github.com/arifintahu)** - Creator & Maintainer

### Community Contributors

<table>
  <tr>
    <td align="center">
      <a href="https://github.com/Mayne-X">
        <img src="https://github.com/Mayne-X.png" width="80" height="80" alt="@Mayne-X" /><br />
        <sub><b>@Mayne-X</b></sub>
      </a>
    </td>
  </tr>
</table>

### How to Become a Contributor

1. Fork the repository
2. Make meaningful contributions
3. Submit pull requests
4. Help with issues and discussions
5. Spread the word about Dexplorer!

---

<div align="center">
  <p>
    <strong>Made with ❤️ for the Cosmos ecosystem</strong>
  </p>
  <p>
    <a href="#top">⬆️ Back to Top</a>
  </p>
</div>
