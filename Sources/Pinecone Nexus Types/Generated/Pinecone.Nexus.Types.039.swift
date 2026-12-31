public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var type: String
        public var size: Int64?

        public init(id: String, name: String, type: String, size: Int64? = nil) {
            self.id = id
            self.name = name
            self.type = type
            self.size = size
        }
    }
}
