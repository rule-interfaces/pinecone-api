public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManifestTemplateCatalog: Hashable, Sendable, JSON.Coded {
        public var version: Int64
        public var defaultId: String
        public var templates: [Pinecone.Nexus.ManifestTemplate]

        public init(version: Int64, defaultId: String, templates: [Pinecone.Nexus.ManifestTemplate]) {
            self.version = version
            self.defaultId = defaultId
            self.templates = templates
        }
    }
}
