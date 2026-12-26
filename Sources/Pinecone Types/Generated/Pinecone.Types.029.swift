public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectList: Hashable, Sendable, JSON.Coded {
        public var data: [Pinecone.Project]

        public init(data: [Pinecone.Project]) {
            self.data = data
        }
    }
}
