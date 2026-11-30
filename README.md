# [Audio Transcription API](https://apiverve.com/marketplace/audiotranscription?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)

Audio Transcription converts speech in an audio or video file into text. Upload the file or send a public URL and get the full transcript, timed segments with start and end seconds, and the spoken language, detected automatically from 99 languages or set by you. Paid plans add word-level timestamps and confidence scores. Long recordings are transcribed in windows you continue with offset.

The Audio Transcription API provides a simple, reliable way to integrate audio transcription functionality into your applications. Built for developers who need production-ready audio transcription capabilities without the complexity of building from scratch.

**[View API Details →](https://apiverve.com/marketplace/audiotranscription?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![API Status](https://img.shields.io/badge/Status-Active-green.svg)](https://apiverve.com/marketplace/audiotranscription?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
[![Method](https://img.shields.io/badge/Method-POST-blue.svg)](#)
[![Platform](https://img.shields.io/badge/Platform-Multi--Platform-orange.svg)](#installation)

**Available on:**
[![npm](https://img.shields.io/badge/npm-CB3837?style=flat&logo=npm&logoColor=white)](https://www.npmjs.com/package/@apiverve/audiotranscription)
[![NuGet](https://img.shields.io/badge/NuGet-004880?style=flat&logo=nuget&logoColor=white)](https://www.nuget.org/packages/APIVerve.API.AudioTranscription)
[![PyPI](https://img.shields.io/badge/PyPI-3776AB?style=flat&logo=python&logoColor=white)](https://pypi.org/project/apiverve-audiotranscription/)
[![RubyGems](https://img.shields.io/badge/RubyGems-E9573F?style=flat&logo=rubygems&logoColor=white)](https://rubygems.org/gems/apiverve_audiotranscription)
[![Packagist](https://img.shields.io/badge/Packagist-F28D1A?style=flat&logo=packagist&logoColor=white)](https://packagist.org/packages/apiverve/audiotranscription)
[![Go](https://img.shields.io/badge/Go-00ADD8?style=flat&logo=go&logoColor=white)](#-go)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)](https://pub.dev/packages/apiverve_audiotranscription)
[![JitPack](https://img.shields.io/badge/JitPack-2E7D32?style=flat&logo=android&logoColor=white)](#-android-jitpack)

---

## Quick Start

### Using JavaScript

```javascript
async function callAudioTranscriptionAPI() {
    try {
        const requestBody = {
    "audio": "https://www.nasa.gov/wp-content/uploads/2015/01/590325main_ringtone_kennedy_WeChoose.mp3"
};

        const response = await fetch('https://api.apiverve.com/v1/audiotranscription', {
            method: 'POST',
            headers: {
                'x-api-key': 'YOUR_API_KEY_HERE',
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(requestBody)
        });

        const data = await response.json();
        console.log(data);
    } catch (error) {
        console.error('Error:', error);
    }
}

callAudioTranscriptionAPI();
```

### Using cURL

```bash
curl -X POST "https://api.apiverve.com/v1/audiotranscription" \
  -H "x-api-key: YOUR_API_KEY_HERE" \
  -F "audio=@/path/to/your-file"
# Accepted formats: .mp3, .wav, .m4a, .aac, .flac, .ogg, .wma, .mp4, .mov, .webm, .mkv, .m4v, .avi (max 25MB)
```

**Get your API key:** [https://apiverve.com](https://apiverve.com)

**📁 For more examples, see the [examples folder](./examples/)**

---

## Installation

Choose your preferred programming language:

### 📦 NPM (JavaScript/Node.js)

```bash
npm install @apiverve/audiotranscription
```

[**View NPM Package →**](https://www.npmjs.com/package/@apiverve/audiotranscription) | [**Package Code →**](./npm/)

---

### 🔷 NuGet (.NET/C#)

```bash
dotnet add package APIVerve.API.AudioTranscription
```

[**View NuGet Package →**](https://www.nuget.org/packages/APIVerve.API.AudioTranscription) | [**Package Code →**](./nuget/)

---

### 🐍 Python (PyPI)

```bash
pip install apiverve-audiotranscription
```

[**View PyPI Package →**](https://pypi.org/project/apiverve-audiotranscription/) | [**Package Code →**](./python/)

---

### 💎 Ruby (RubyGems)

```bash
gem install apiverve_audiotranscription
```

[**View RubyGems Package →**](https://rubygems.org/gems/apiverve_audiotranscription) | [**Package Code →**](./ruby/)

---

### 🐘 PHP (Packagist)

```bash
composer require apiverve/audiotranscription
```

[**View Packagist Package →**](https://packagist.org/packages/apiverve/audiotranscription) | [**Package Code →**](./php/)

---

### 🎯 Dart (pub.dev)

```bash
dart pub add apiverve_audiotranscription
```

[**View pub.dev Package →**](https://pub.dev/packages/apiverve_audiotranscription) | [**Package Code →**](./dart/)

---

### 🤖 Android (JitPack)

```gradle
implementation 'com.github.apiverve:audiotranscription-api:1.0.0'
```

[**Package Code →**](./android/)

---

### 🐹 Go

```bash
go get github.com/apiverve/audiotranscription-api/go
```

[**Package Code →**](./go/)

---

## Why Use This API?

| Feature | Benefit |
|---------|---------|
| **Multi-language SDKs** | Native packages for JavaScript, Python, C#, Go, and Android |
| **Simple Integration** | Single API key authentication, consistent response format |
| **Production Ready** | 99.9% uptime SLA, served from 24 global regions |
| **Comprehensive Docs** | Full examples, OpenAPI spec, and dedicated support |

---

## Documentation

- 🏠 **API Home:** [Audio Transcription API](https://apiverve.com/marketplace/audiotranscription?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 📚 **API Reference:** [docs.apiverve.com/ref/audiotranscription](https://docs.apiverve.com/ref/audiotranscription)
- 📖 **OpenAPI Spec:** [openapi.yaml](./openapi.yaml)
- 💡 **Examples:** [examples/](./examples/)

---

## What Can You Build?

The Audio Transcription API is commonly used for:

- **Web Applications** - Add audio transcription features to your frontend or backend
- **Mobile Apps** - Native SDKs for Android development
- **Automation** - Integrate with n8n, Zapier, or custom workflows
- **SaaS Products** - Enhance your product with audio transcription capabilities
- **Data Pipelines** - Process and analyze data at scale

---

## API Reference

### Authentication
All requests require an API key in the header:
```
x-api-key: YOUR_API_KEY_HERE
```

Get your API key: [https://apiverve.com](https://apiverve.com)

### Response Format

Every APIVerve endpoint returns the same envelope — check `status`, then read `data`:

```json
{
  "status": "ok",
  "error": null,
  "data": { ... }
}
```

### Example Response

A real response from the Audio Transcription API:

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "text": "We choose to go to the moon in this decade and do the other things. Not because they are easy, but because they are hard. Three, two, one, zero, all engine running. Lift off. We have a lift off. 32 minutes past the hour. Lift off on Apollo 11.",
    "language": "en",
    "languageProbability": 0.978,
    "duration": 20.09,
    "offset": 0,
    "processedSeconds": 20.09,
    "speechSeconds": 20.09,
    "truncated": false,
    "nextOffset": null,
    "wordCount": 49,
    "segmentCount": 4,
    "segments": [
      {
        "start": 0,
        "end": 4.4,
        "text": "We choose to go to the moon in this decade and do the other things.",
        "confidence": 0.778
      },
      {
        "start": 4.4,
        "end": 7.8,
        "text": "Not because they are easy, but because they are hard.",
        "confidence": 0.778
      },
      {
        "start": 7.8,
        "end": 13.6,
        "text": "Three, two, one, zero, all engine running.",
        "confidence": 0.778
      },
      {
        "start": 13.6,
        "end": 20,
        "text": "Lift off. We have a lift off. 32 minutes past the hour. Lift off on Apollo 11.",
        "confidence": 0.778
      }
    ],
    "billedMinutes": 1,
    "model": "whisper-small"
  }
}
```

---

## Support & Community

- 🏠 **API Home**: [Audio Transcription API](https://apiverve.com/marketplace/audiotranscription?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 💬 **Support**: [https://apiverve.com/contact](https://apiverve.com/contact)
- 🐛 **Issues**: [GitHub Issues](../../issues)
- 📖 **Documentation**: [https://docs.apiverve.com](https://docs.apiverve.com)
- 🌐 **Website**: [https://apiverve.com](https://apiverve.com)

---

## Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

---

## Security

For security concerns, please review our [Security Policy](SECURITY.md).

---

## License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

---

## Acknowledgments

Built with ❤️ by [APIVerve](https://apiverve.com)

Copyright © 2026 APIVerve. All rights reserved.
