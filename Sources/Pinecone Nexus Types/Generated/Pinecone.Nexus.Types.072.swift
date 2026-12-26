public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StepTruncation: Hashable, Sendable, JSON.Coded {
        public var truncated: Bool?
        public var droppedDocuments: Int64?
        public var droppedToolCalls: Int64?

        public init(truncated: Bool? = nil, droppedDocuments: Int64? = nil, droppedToolCalls: Int64? = nil) {
            self.truncated = truncated
            self.droppedDocuments = droppedDocuments
            self.droppedToolCalls = droppedToolCalls
        }
    }
}
