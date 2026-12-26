public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArtifactReclaim: Hashable, Sendable, JSON.Coded {
        public var removedId: String
        public var addedId: String
        public var version: Int64

        public init(removedId: String, addedId: String, version: Int64) {
            self.removedId = removedId
            self.addedId = addedId
            self.version = version
        }
    }
}
