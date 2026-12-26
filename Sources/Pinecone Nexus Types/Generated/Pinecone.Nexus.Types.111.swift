public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackDetails: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var sampleQueries: [String]

        public init(description: String, sampleQueries: [String]) {
            self.description = description
            self.sampleQueries = sampleQueries
        }
    }
}
