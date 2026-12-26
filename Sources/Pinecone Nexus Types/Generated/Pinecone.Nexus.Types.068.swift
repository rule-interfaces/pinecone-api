public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EdgeType: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var from: String
        public var to: String
        public var description: String?
        public var attributes: [String]?

        public init(name: String, from: String, to: String, description: String? = nil, attributes: [String]? = nil) {
            self.name = name
            self.from = from
            self.to = to
            self.description = description
            self.attributes = attributes
        }
    }
}
