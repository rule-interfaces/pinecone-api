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
        public var manifest: Pinecone.Nexus.Manifest
        public var `default`: Bool?

        public init(id: String, label: String, description: String, whenToUse: String, sampleQuestions: [String], manifest: Pinecone.Nexus.Manifest, default: Bool? = nil) {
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
