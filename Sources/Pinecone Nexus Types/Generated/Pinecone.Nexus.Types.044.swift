public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CorpusGroup: Hashable, Sendable, JSON.Coded {
        public var groupKey: String
        public var memberSources: [String]
        public var canonicalName: String
        public var membershipHash: String
        public var addedVersion: Int64

        public init(groupKey: String, memberSources: [String], canonicalName: String, membershipHash: String, addedVersion: Int64) {
            self.groupKey = groupKey
            self.memberSources = memberSources
            self.canonicalName = canonicalName
            self.membershipHash = membershipHash
            self.addedVersion = addedVersion
        }
    }
}
