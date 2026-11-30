/**
 * Basic Example - Audio Transcription API
 *
 * This example demonstrates how to use the Audio Transcription API.
 * Make sure to set your API key in the .env file or replace '[YOUR_API_KEY]' below.
 */

require('dotenv').config();
const audiotranscriptionAPI = require('../index.js');

// Initialize the API client
const api = new audiotranscriptionAPI({
    api_key: process.env.API_KEY || '[YOUR_API_KEY]'
});

// Example query
// This API requires a file upload
// You can pass a file path, Buffer, or ReadStream
var filePath = '/path/to/audio.mp3';

// Make the API request using callback
console.log('Making request to Audio Transcription API...\n');

api.executeWithFile(filePath,
    {
        fields: {
        language: 'en',
        offset: 0,
        wordTimestamps: 'wordTimestamps'
        }
    }, function (error, data) {
    if (error) {
        console.error('Error occurred:');
        if (error.error) {
            console.error('Message:', error.error);
            console.error('Status:', error.status);
        } else {
            console.error(JSON.stringify(error, null, 2));
        }
        return;
    }

    console.log('Response:');
    console.log(JSON.stringify(data, null, 2));
});
