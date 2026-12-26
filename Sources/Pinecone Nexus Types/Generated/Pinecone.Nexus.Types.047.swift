public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PointerEntry: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var mention: String?
        public var seq: Int64?

        public init(type: String, name: String, mention: String? = nil, seq: Int64? = nil) {
            self.type = type
            self.name = name
            self.mention = mention
            self.seq = seq
        }
    }
}
