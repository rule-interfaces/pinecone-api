public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StepStrategy: Hashable, Sendable, JSON.Coded {
        public var kind: String?
        public var fns: [String]?
        public var label: String?
        public var scope: [String]?

        public init(kind: String? = nil, fns: [String]? = nil, label: String? = nil, scope: [String]? = nil) {
            self.kind = kind
            self.fns = fns
            self.label = label
            self.scope = scope
        }
    }
}
