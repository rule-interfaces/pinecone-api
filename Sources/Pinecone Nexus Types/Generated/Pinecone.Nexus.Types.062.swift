public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskStep: Hashable, Sendable, JSON.Coded {
        public var stepId: String
        public var status: String
        public var type: String?
        public var content: String?
        public var commentary: String?
        public var code: String?
        public var result: String?
        public var cumInputTokens: Int64?
        public var cumOutputTokens: Int64?
        public var jobId: String?
        public var path: String?

        public init(
            stepId: String,
            status: String,
            type: String? = nil,
            content: String? = nil,
            commentary: String? = nil,
            code: String? = nil,
            result: String? = nil,
            cumInputTokens: Int64? = nil,
            cumOutputTokens: Int64? = nil,
            jobId: String? = nil,
            path: String? = nil
        ) {
            self.stepId = stepId
            self.status = status
            self.type = type
            self.content = content
            self.commentary = commentary
            self.code = code
            self.result = result
            self.cumInputTokens = cumInputTokens
            self.cumOutputTokens = cumOutputTokens
            self.jobId = jobId
            self.path = path
        }
    }
}
