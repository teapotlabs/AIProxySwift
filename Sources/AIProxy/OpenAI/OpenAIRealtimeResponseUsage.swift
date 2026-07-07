//
//  OpenAIRealtimeResponseUsage.swift
//  AIProxy
//
//  Token usage reported by the Realtime API on every "response.done" event.
//  Mirrors the GA `response.usage` payload:
//  https://platform.openai.com/docs/api-reference/realtime-server-events/response/done
//
//  All fields are optional — OpenAI omits detail blocks for some response
//  types (e.g. cancelled responses) and has renamed detail keys between
//  API revisions, so absence must never be an error.

nonisolated public struct OpenAIRealtimeResponseUsage: Sendable {
    public let totalTokens: Int?
    public let inputTokens: Int?
    public let outputTokens: Int?
    public let inputTextTokens: Int?
    public let inputAudioTokens: Int?
    public let inputCachedTokens: Int?
    public let cachedTextTokens: Int?
    public let cachedAudioTokens: Int?
    public let outputTextTokens: Int?
    public let outputAudioTokens: Int?

    init(json: [String: Any]) {
        self.totalTokens = json["total_tokens"] as? Int
        self.inputTokens = json["input_tokens"] as? Int
        self.outputTokens = json["output_tokens"] as? Int

        let inputDetails = json["input_token_details"] as? [String: Any]
        self.inputTextTokens = inputDetails?["text_tokens"] as? Int
        self.inputAudioTokens = inputDetails?["audio_tokens"] as? Int
        self.inputCachedTokens = inputDetails?["cached_tokens"] as? Int

        let cachedDetails = inputDetails?["cached_tokens_details"] as? [String: Any]
        self.cachedTextTokens = cachedDetails?["text_tokens"] as? Int
        self.cachedAudioTokens = cachedDetails?["audio_tokens"] as? Int

        let outputDetails = json["output_token_details"] as? [String: Any]
        self.outputTextTokens = outputDetails?["text_tokens"] as? Int
        self.outputAudioTokens = outputDetails?["audio_tokens"] as? Int
    }
}
