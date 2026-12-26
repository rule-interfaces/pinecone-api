public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManifestTemplate: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var label: String
        public var description: String
        public var whenToUse: String
        public var sampleQuestions: [String]
        public var manifest: Pinecone.Nexus.ManifestTemplate.Manifest
        public var `default`: Bool?

        public init(id: String, label: String, description: String, whenToUse: String, sampleQuestions: [String], manifest: Pinecone.Nexus.ManifestTemplate.Manifest, default: Bool? = nil) {
            self.id = id
            self.label = label
            self.description = description
            self.whenToUse = whenToUse
            self.sampleQuestions = sampleQuestions
            self.manifest = manifest
            self.`default` = `default`
        }
    }
}

extension Pinecone.Nexus.ManifestTemplate {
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
