public import JSON
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginationResponse: Hashable, Sendable, JSON.Coded {
        public var next: String

        public init(next: String) {
            self.next = next
        }
    }
}
