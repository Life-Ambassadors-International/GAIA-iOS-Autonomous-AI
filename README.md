# 🌌 GAIA iOS Autonomous AI

![Platform](https://img.shields.io/badge/Platform-iOS%2017%2B-blue)
![Swift](https://img.shields.io/badge/Swift-5.9-orange)
![License](https://img.shields.io/badge/License-MIT-green)
![AI](https://img.shields.io/badge/AI-Local%20LLM-purple)

**Fully Autonomous Offline AI iOS System • Local LLM Integration (llama.cpp + MLX) • SwiftUI Agentic Interface • GitHub Actions Auto-Build • Complete Sovereign AI for iPhone 14+**

## 🚀 Overview

GAIA (General Autonomous Intelligence Architecture) is a complete, production-ready iOS application providing fully offline, local AI capabilities on iPhone 14+ devices. Built for Life Ambassadors International, this system enables sovereign AI workflows without cloud dependencies.

### ✨ Key Features

- **100% Offline Operation**: All AI inference runs locally on device
- **Local LLM Integration**: llama.cpp + Apple MLX for optimal performance
- **SwiftUI Native Interface**: Modern, responsive agentic workflow UI
- **GitHub Actions CI/CD**: Automated builds and IPA generation
- **Zero Cloud Dependencies**: Complete privacy and data sovereignty
- **iPhone 14+ Optimized**: Leverages Apple Silicon Neural Engine

---

## 🏗️ Architecture

### Technology Stack

```
┌─────────────────────────────────────────────┐
│           SwiftUI Interface Layer            │
├─────────────────────────────────────────────┤
│         GAIACore Framework                   │
│  • State Management                          │
│  • Workflow Orchestration                    │
│  • Memory Management                         │
├─────────────────────────────────────────────┤
│         GAIALocalLLM Framework               │
│  • llama.cpp Integration (CPU/GPU)           │
│  • Apple MLX (Neural Engine)                 │
│  • Model Loading & Caching                   │
├─────────────────────────────────────────────┤
│         Foundation / Core ML / Metal         │
└─────────────────────────────────────────────┘
```

### Core Components

1. **GAIACore**: State management, agentic workflows
2. **GAIALocalLLM**: LLM inference engine
3. **SwiftUI App**: User interface and interactions
4. **Model Manager**: Downloads and manages LLM models

---

## 📦 Installation & Setup

### Prerequisites

- **macOS 14+ (Sonoma)**
- **Xcode 15+**
- **iPhone 14+ or M1+ Mac** (for testing)
- **Git** and **GitHub Account**

### Step 1: Clone Repository

```bash
git clone https://github.com/Life-Ambassadors-International/GAIA-iOS-Autonomous-AI.git
cd GAIA-iOS-Autonomous-AI
```

### Step 2: Install Dependencies

Swift Package Manager will automatically resolve dependencies:

```bash
xed .
```

Xcode will fetch:
- SwiftLLM (llama.cpp wrapper)
- MLX-Swift (Apple MLX framework)
- Swift Transformers

### Step 3: Download LLM Models

Place quantized GGUF models in `Sources/GAIALocalLLM/Models/`:

**Recommended Models:**
```bash
# TinyLlama 1.1B (Fast, 600MB)
wget https://huggingface.co/TheBloke/TinyLlama-1.1B-Chat-v1.0-GGUF/resolve/main/tinyllama-1.1b-chat-v1.0.Q4_K_M.gguf

# Phi-3 Mini 3.8B (Balanced, 2.2GB)
wget https://huggingface.co/microsoft/Phi-3-mini-4k-instruct-gguf/resolve/main/Phi-3-mini-4k-instruct-q4.gguf
```

### Step 4: Build Project

```bash
xcodebuild -scheme GAIA-iOS-Autonomous-AI \
  -sdk iphoneos \
  -configuration Release \
  -archivePath ./build/GAIA.xcarchive archive
```

---

## 🔧 GitHub Actions Deployment

### Automated IPA Build

This repository includes a complete GitHub Actions workflow that automatically builds and exports IPA files on every push.

#### Workflow File

Create `.github/workflows/ios-build.yml`:

```yaml
name: iOS Build and Deploy

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

jobs:
  build:
    runs-on: macos-14
    
    steps:
    - uses: actions/checkout@v4
    
    - name: Set up Xcode
      uses: maxim-lobanov/setup-xcode@v1
      with:
        xcode-version: '15.2'
    
    - name: Resolve Swift Package Dependencies
      run: xcodebuild -resolvePackageDependencies
    
    - name: Build Archive
      run: |
        xcodebuild archive \
          -scheme GAIA-iOS-Autonomous-AI \
          -sdk iphoneos \
          -archivePath ./GAIA.xcarchive \
          CODE_SIGN_IDENTITY="" \
          CODE_SIGNING_REQUIRED=NO
    
    - name: Export IPA
      run: |
        xcodebuild -exportArchive \
          -archivePath ./GAIA.xcarchive \
          -exportPath ./build \
          -exportOptionsPlist ExportOptions.plist
    
    - name: Upload IPA Artifact
      uses: actions/upload-artifact@v4
      with:
        name: GAIA-iOS-App
        path: build/*.ipa
```

### Download Built IPA

1. Go to **Actions** tab in GitHub
2. Select latest workflow run
3. Download **GAIA-iOS-App** artifact
4. Extract IPA file

---

## 📱 Sideloading to iPhone 14

### Method 1: AltStore (Recommended)

1. **Install AltStore**: https://altstore.io/
2. **Connect iPhone via WiFi**
3. **Drag IPA into AltStore**
4. **Trust Developer Certificate**: Settings → General → VPN & Device Management

### Method 2: Apple Configurator

1. **Install Apple Configurator** from Mac App Store
2. **Connect iPhone via USB-C**
3. **Add IPA**: Configurator → Add Apps → Choose IPA
4. **Install to device**

### Method 3: Xcode Direct Install

```bash
# Connect iPhone and run:
xcodebuild -scheme GAIA-iOS-Autonomous-AI \
  -destination 'platform=iOS,name=Your iPhone' install
```

---

## 🛠️ Project Structure

```
GAIA-iOS-Autonomous-AI/
├── Package.swift                    # SPM configuration
├── Sources/
│   ├── GAIACore/
│   │   ├── AgenticWorkflow.swift   # Workflow orchestration
│   │   ├── StateManager.swift      # App state
│   │   └── MemoryManager.swift     # Context management
│   ├── GAIALocalLLM/
│   │   ├── LLMEngine.swift         # Inference engine
│   │   ├── ModelLoader.swift       # Model management
│   │   ├── MLXBackend.swift        # Apple MLX integration
│   │   └── Models/                 # GGUF models (git-ignored)
│   └── GAIAApp/
│       ├── GAIAApp.swift          # Main app entry
│       ├── ContentView.swift       # Main UI
│       ├── ChatView.swift          # Chat interface
│       └── SettingsView.swift      # Configuration
├── Tests/
│   └── GAIACoreTests/
├── .github/
│   └── workflows/
│       └── ios-build.yml           # CI/CD pipeline
├── ExportOptions.plist             # IPA export config
└── README.md
```

---

## 🎯 Usage

### First Launch

1. **Open GAIA app**
2. **Select LLM Model** from Settings
3. **Wait for model load** (~5-10 seconds)
4. **Start chatting!**

### Agentic Workflows

GAIA supports autonomous multi-step workflows:

```swift
// Example: Research and summarize
let workflow = AgenticWorkflow(steps: [
    .search("quantum computing advances 2024"),
    .synthesize("Summarize top 3 breakthroughs"),
    .output
])
```

### Offline Capabilities

- ✅ Text generation
- ✅ Question answering
- ✅ Code generation
- ✅ Creative writing
- ✅ Task planning
- ⚠️ No internet required!

---

## ⚡ Performance

### Benchmarks (iPhone 14 Pro)

| Model | Size | Tokens/sec | Memory |
|-------|------|------------|--------|
| TinyLlama 1.1B | 600MB | ~45 t/s | 1.2GB |
| Phi-3 Mini 3.8B | 2.2GB | ~22 t/s | 3.5GB |
| Llama 3.2 3B | 2.0GB | ~18 t/s | 3.2GB |

**Optimizations:**
- Metal GPU acceleration
- Apple Neural Engine
- Quantized models (Q4_K_M)
- Efficient memory management

---

## 🔐 Privacy & Security

- **100% On-Device**: No data leaves your iPhone
- **No Telemetry**: Zero tracking or analytics
- **Open Source**: Fully auditable code
- **Sovereign AI**: You control everything

---

## 🤝 Contributing

We welcome contributions! Please:

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

---

## 📄 License

MIT License - see [LICENSE](LICENSE) file

---

## 🌟 Acknowledgments

- **llama.cpp**: https://github.com/ggerganov/llama.cpp
- **MLX**: https://github.com/ml-explore/mlx
- **Swift Transformers**: https://github.com/huggingface/swift-transformers

---

## 📞 Support

**Life Ambassadors International**
- Website: https://lifeambassadorsint.org
- Email: mbanksbey@lifeambassadorsint.org
- GitHub: https://github.com/Life-Ambassadors-International

---

## 🚀 Roadmap

- [x] Local LLM integration
- [x] SwiftUI interface
- [x] GitHub Actions CI/CD
- [ ] Voice input/output
- [ ] Multi-modal support (images)
- [ ] RAG (Retrieval Augmented Generation)
- [ ] Custom fine-tuning support
- [ ] Multi-device sync (local network)

---

**Built with ❤️ by Life Ambassadors International**

*Empowering sovereign consciousness through decentralized AI*
