public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAssistantResult: Hashable, Sendable, JSON.Coded {
        public var assistantName: String?
        public var instructions: String?
        public var metadata: JSON?

        public init(assistantName: String? = nil, instructions: String? = nil, metadata: JSON? = nil) {
            self.assistantName = assistantName
            self.instructions = instructions
            self.metadata = metadata
        }
    }
}
