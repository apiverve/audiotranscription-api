# Audio Transcription API - Ruby Gem

Audio Transcription converts speech in an audio or video file into text. Upload the file or send a public URL and get the full transcript, timed segments with start and end seconds, and the spoken language, detected automatically from 99 languages or set by you. Paid plans add word-level timestamps and confidence scores. Long recordings are transcribed in windows you continue with offset.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'apiverve_audiotranscription'
```

And then execute:

```bash
$ bundle install
```

Or install it yourself as:

```bash
$ gem install apiverve_audiotranscription
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```ruby
require 'apiverve_audiotranscription'

# Initialize the client
client = APIVerve::Audiotranscription::Client.new(api_key: "YOUR_API_KEY")

# Make a request
response = client.execute({
  audio: "",
  language: "en",
  offset: 0,
  wordTimestamps: 
})

# Print the response
puts response
```

### File Upload

```ruby
# Upload a file
response = client.execute_with_file("/path/to/file.jpg")

# Or use a URL
response = client.execute_with_url("https://example.com/image.jpg")
```

### Error Handling

```ruby
begin
  response = client.execute({ audio: "https://www.nasa.gov/wp-content/uploads/2015/01/590325main_ringtone_kennedy_WeChoose.mp3" })
  puts response["data"]
rescue APIVerve::Audiotranscription::ValidationError => e
  puts "Validation error: #{e.errors.join(', ')}"
rescue APIVerve::Audiotranscription::APIError => e
  puts "API error: #{e.message}"
  puts "Status code: #{e.status_code}"
end
```

### Debug Mode

```ruby
# Enable debug logging
client = APIVerve::Audiotranscription::Client.new(
  api_key: "YOUR_API_KEY",
  debug: true
)
```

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

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/audiotranscription?utm_source=rubygems&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/audiotranscription?utm_source=ruby&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/audiotranscription?utm_source=ruby&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This gem is available under the [MIT License](LICENSE).
