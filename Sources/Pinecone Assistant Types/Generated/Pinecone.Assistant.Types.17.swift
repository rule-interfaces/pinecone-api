public import JSON
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentFilterResults: Hashable, Sendable, JSON.Coded {
        public var spec: String?
        public var results: JSON?

        public init(spec: String? = nil, results: JSON? = nil) {
            self.spec = spec
            self.results = results
        }
    }
}
