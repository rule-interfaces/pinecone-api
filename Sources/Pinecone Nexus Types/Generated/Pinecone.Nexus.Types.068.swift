public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TraceCall: Hashable, Sendable, JSON.Coded {
        public var fn: String?
        public var category: String?
        public var args: JSON?
        public var result: JSON?
        public var durationMs: Int64?
        public var ok: Bool?
        public var scoreSpace: String?
        public var error: String?

        public init(fn: String? = nil, category: String? = nil, args: JSON? = nil, result: JSON? = nil, durationMs: Int64? = nil, ok: Bool? = nil, scoreSpace: String? = nil, error: String? = nil) {
            self.fn = fn
            self.category = category
            self.args = args
            self.result = result
            self.durationMs = durationMs
            self.ok = ok
            self.scoreSpace = scoreSpace
            self.error = error
        }
    }
}
