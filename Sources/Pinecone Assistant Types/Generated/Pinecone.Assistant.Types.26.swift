public import JSON
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HighlightModel: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var content: String

        public init(type: String, content: String) {
            self.type = type
            self.content = content
        }
    }
}
