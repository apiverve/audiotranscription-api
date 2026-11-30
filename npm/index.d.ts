declare module '@apiverve/audiotranscription' {
  export interface audiotranscriptionOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface audiotranscriptionResponse {
    status: string;
    error: string | null;
    data: AudioTranscriptionData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface AudioTranscriptionData {
      text:                null | string;
      language:            null | string;
      languageProbability: number | null;
      duration:            number | null;
      offset:              number | null;
      processedSeconds:    number | null;
      speechSeconds:       number | null;
      truncated:           boolean | null;
      nextOffset:          null;
      wordCount:           number | null;
      segmentCount:        number | null;
      segments:            Segment[];
      billedMinutes:       number | null;
      model:               null | string;
  }
  
  interface Segment {
      start:      number | null;
      end:        number | null;
      text:       null | string;
      confidence: number | null;
  }

  export default class audiotranscriptionWrapper {
    constructor(options: audiotranscriptionOptions);

    execute(callback: (error: any, data: audiotranscriptionResponse | null) => void): Promise<audiotranscriptionResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: audiotranscriptionResponse | null) => void): Promise<audiotranscriptionResponse>;
    execute(query?: Record<string, any>): Promise<audiotranscriptionResponse>;
  }
}
