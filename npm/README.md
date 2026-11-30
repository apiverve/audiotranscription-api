# Audio Transcription API

Audio Transcription converts speech in an audio or video file into text. Upload the file or send a public URL and get the full transcript, timed segments with start and end seconds, and the spoken language, detected automatically from 99 languages or set by you. Paid plans add word-level timestamps and confidence scores. Long recordings are transcribed in windows you continue with offset.

[![npm version](https://img.shields.io/npm/v/@apiverve/audiotranscription.svg)](https://www.npmjs.com/package/@apiverve/audiotranscription)

This is a JavaScript wrapper for the [Audio Transcription API](https://apiverve.com/marketplace/audiotranscription?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Installation

Using npm:
```shell
npm install @apiverve/audiotranscription
```

Using yarn:
```shell
yarn add @apiverve/audiotranscription
```

---

## Configuration

Before using the Audio Transcription API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Quick Start

[Get started with the Quick Start Guide](https://docs.apiverve.com/quickstart?utm_source=npm&utm_medium=referral&utm_content=readme)

The Audio Transcription API documentation is found here: [https://docs.apiverve.com/ref/audiotranscription](https://docs.apiverve.com/ref/audiotranscription?utm_source=npm&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```javascript
const audiotranscriptionAPI = require('@apiverve/audiotranscription');
const api = new audiotranscriptionAPI({
    api_key: '[YOUR_API_KEY]'
});
```

---

## Usage

### File Upload

This API requires a file upload. Use `executeWithFile()` to upload files:

```javascript
// Upload a file (path, Buffer, or ReadStream)
api.executeWithFile('/path/to/file.audio', options, callback);
```

**Accepted file types:** .mp3, .wav, .m4a, .aac, .flac, .ogg, .wma, .mp4, .mov, .webm, .mkv, .m4v, .avi
**Maximum file size:** 25 MB

### Available Parameters

Pass additional parameters via `options.fields`:

| Parameter | Type | Description |
|-----------|------|-------------|
| `language` | string | ISO 639-1 code of the spoken language, such as en or es; detected automatically when omitted |
| `offset` | number | Second of the file to start from, to continue a long file with the nextOffset of the previous call; 0 when omitted |
| `wordTimestamps` | boolean | Add each word's start and end time and confidence to the segments |

```javascript
api.executeWithFile('/path/to/file', {
    fields: {
        language: 'en',
        offset: 0,
        wordTimestamps: 'wordTimestamps'
    }
});
```

---

### Perform Request

Using the API is simple. All you have to do is make a request. The API will return a response with the data you requested.

```javascript
// This API requires a file upload
// You can pass a file path, Buffer, or ReadStream
var filePath = '/path/to/audio.mp3';

api.executeWithFile(filePath,
    {
        fields: {
        language: 'en',
        offset: 0,
        wordTimestamps: 'wordTimestamps'
        }
    }, function (error, data) {
    if (error) {
        return console.error(error);
    } else {
        console.log(data);
    }
});
```

---

### Using Promises

You can also use promises to make requests. The API returns a promise that you can use to handle the response.

```javascript
// This API requires a file upload
// You can pass a file path, Buffer, or ReadStream
var filePath = '/path/to/audio.mp3';

api.executeWithFile(filePath, { fields: { /* parameters */ } })
    .then(data => {
        console.log(data);
    })
    .catch(error => {
        console.error(error);
    });
```

---

### Using Async/Await

You can also use async/await to make requests. The API returns a promise that you can use to handle the response.

```javascript
async function makeRequest() {
    // This API requires a file upload
// You can pass a file path, Buffer, or ReadStream
var filePath = '/path/to/audio.mp3';

    try {
        const data = await api.executeWithFile(filePath, { fields: { /* parameters */ } });
        console.log(data);
    } catch (error) {
        console.error(error);
    }
}
```

---

## Example Response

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

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## Updates

Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=npm&utm_medium=referral&utm_content=readme) and [Privacy Policy](https://apiverve.com/privacy?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
