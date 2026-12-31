public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProfileInput: Hashable, Sendable, JSON.Coded {
        public var manifest: Pinecone.Nexus.Manifest
        public var trigger: String

        public init(manifest: Pinecone.Nexus.Manifest, trigger: String) {
            self.manifest = manifest
            self.trigger = trigger
        }
    }
}
