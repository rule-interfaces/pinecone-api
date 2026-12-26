public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorItemList: Hashable, Sendable, JSON.Coded {
        public var folder: String
        public var items: [Pinecone.Nexus.ConnectorItem]

        public init(folder: String, items: [Pinecone.Nexus.ConnectorItem]) {
            self.folder = folder
            self.items = items
        }
    }
}
