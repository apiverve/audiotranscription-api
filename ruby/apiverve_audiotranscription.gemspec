# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "apiverve_audiotranscription"
  spec.version       = "1.2.7"
  spec.authors       = ["APIVerve"]
  spec.email         = ["hello@apiverve.com"]

  spec.summary       = "Audio Transcription API - Ruby Client"
  spec.description   = "Audio Transcription converts speech in an audio or video file into text. Upload the file or send a public URL and get the full transcript, timed segments with start and end seconds, and the spoken language, detected automatically from 99 languages or set by you. Paid plans add word-level timestamps and confidence scores. Long recordings are transcribed in windows you continue with offset."
  spec.homepage      = "https://apiverve.com/marketplace/audiotranscription?utm_source=ruby&utm_medium=referral&utm_content=homepage"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/apiverve/audiotranscription-API/tree/main/ruby"
  spec.metadata["changelog_uri"] = "https://apiverve.com/changelog"
  spec.metadata["documentation_uri"] = "https://docs.apiverve.com/ref/audiotranscription"

  spec.files = Dir.glob("{lib}/**/*") + %w[README.md LICENSE]
  spec.require_paths = ["lib"]

  spec.add_dependency "faraday", ">= 1.0", "< 3.0"
  spec.add_dependency "faraday-multipart", "~> 1.0"
  spec.add_dependency "json", "~> 2.0"
end
