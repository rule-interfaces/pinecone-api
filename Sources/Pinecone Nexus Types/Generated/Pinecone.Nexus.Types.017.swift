public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutSourceMetadataResult: Hashable, Sendable, JSON.Coded {
        public var accepted: [String: Int64]
        public var failed: [String: String]
        public var curate: String

        public init(accepted: [String: Int64], failed: [String: String], curate: String) {
            self.accepted = accepted
            self.failed = failed
            self.curate = curate
        }
    }
}
