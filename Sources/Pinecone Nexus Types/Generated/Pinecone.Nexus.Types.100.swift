public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CurateNoopOutput: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var flipped: Bool
        public var versioned: Bool
        public var mode: String
        public var scope: String
        public var delta: String

        public init(status: String, flipped: Bool, versioned: Bool, mode: String, scope: String, delta: String) {
            self.status = status
            self.flipped = flipped
            self.versioned = versioned
            self.mode = mode
            self.scope = scope
            self.delta = delta
        }
    }
}
