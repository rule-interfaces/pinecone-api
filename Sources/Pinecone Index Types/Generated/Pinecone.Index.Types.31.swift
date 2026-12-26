public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchMatchTerms: Hashable, Sendable, JSON.Coded {
        public var strategy: String
        public var terms: [String]

        public init(strategy: String, terms: [String]) {
            self.strategy = strategy
            self.terms = terms
        }
    }
}
