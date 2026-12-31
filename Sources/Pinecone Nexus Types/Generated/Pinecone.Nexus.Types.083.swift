public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestoreInput: Hashable, Sendable, JSON.Coded {
        public var packKey: String
        public var packFilename: String
        public var targetContextId: String
        public var targetSlug: String
        public var targetName: String
        public var sampleQueries: [String]?

        public init(packKey: String, packFilename: String, targetContextId: String, targetSlug: String, targetName: String, sampleQueries: [String]? = nil) {
            self.packKey = packKey
            self.packFilename = packFilename
            self.targetContextId = targetContextId
            self.targetSlug = targetSlug
            self.targetName = targetName
            self.sampleQueries = sampleQueries
        }
    }
}
