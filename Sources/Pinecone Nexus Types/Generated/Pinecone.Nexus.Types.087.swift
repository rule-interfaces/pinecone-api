public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProfileInput: Hashable, Sendable, JSON.Coded {
        public var manifest: Pinecone.Nexus.ProfileInput.Manifest
        public var trigger: String

        public init(manifest: Pinecone.Nexus.ProfileInput.Manifest, trigger: String) {
            self.manifest = manifest
            self.trigger = trigger
        }
    }
}

extension Pinecone.Nexus.ProfileInput {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Manifest: Hashable, Sendable, JSON.Coded {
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
