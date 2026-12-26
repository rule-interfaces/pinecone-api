public import JSON
public import JSON_Macros

extension Pinecone.Evaluation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fact: Hashable, Sendable, JSON.Coded {
        public var content: String

        public init(content: String) {
            self.content = content
        }
    }
}
