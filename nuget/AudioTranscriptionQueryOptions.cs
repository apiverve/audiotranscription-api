using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.AudioTranscription
{
    /// <summary>
    /// Query options for the Audio Transcription API
    /// </summary>
    public class AudioTranscriptionQueryOptions
    {
        /// <summary>
        /// The audio or video file to transcribe (MP3, WAV, M4A, FLAC, OGG, MP4, WebM and more; up to 10 MB on Free, 25 MB on paid plans), or a public file URL
        /// </summary>
        [JsonProperty("audio")]
        public string Audio { get; set; }

        /// <summary>
        /// ISO 639-1 code of the spoken language, such as en or es; detected automatically when omitted
        /// </summary>
        [JsonProperty("language")]
        public string Language { get; set; }

        /// <summary>
        /// Second of the file to start from, to continue a long file with the nextOffset of the previous call; 0 when omitted
        /// </summary>
        [JsonProperty("offset")]
        public double? Offset { get; set; }

        /// <summary>
        /// Add each word's start and end time and confidence to the segments
        /// </summary>
        [JsonProperty("wordTimestamps")]
        public bool? WordTimestamps { get; set; }
    }
}
