public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NullableManifest: Hashable, Sendable, JSON.Coded {
        public var curate: Pinecone.Nexus.CurateManifest?
        public var optimize: Pinecone.Nexus.OptimizeManifest?
        public var search: Pinecone.Nexus.SearchManifest?

        public init(curate: Pinecone.Nexus.CurateManifest? = nil, optimize: Pinecone.Nexus.OptimizeManifest? = nil, search: Pinecone.Nexus.SearchManifest? = nil) {
            self.curate = curate
            self.optimize = optimize
            self.search = search
        }
    }
}
