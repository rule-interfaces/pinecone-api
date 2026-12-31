public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportOutput: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var importedItems: Int64
        public var outputFiles: Int64
        public var failed: Int64
        public var skipped: Int64
        public var skippedItems: [Pinecone.Nexus.ImportManifestEntry]
        public var manifestSample: [Pinecone.Nexus.ImportManifestEntry]
        public var manifestTruncated: Bool
        public var manifestFile: String
        public var manifestObject: String?

        public init(
            status: String,
            importedItems: Int64,
            outputFiles: Int64,
            failed: Int64,
            skipped: Int64,
            skippedItems: [Pinecone.Nexus.ImportManifestEntry],
            manifestSample: [Pinecone.Nexus.ImportManifestEntry],
            manifestTruncated: Bool,
            manifestFile: String,
            manifestObject: String? = nil
        ) {
            self.status = status
            self.importedItems = importedItems
            self.outputFiles = outputFiles
            self.failed = failed
            self.skipped = skipped
            self.skippedItems = skippedItems
            self.manifestSample = manifestSample
            self.manifestTruncated = manifestTruncated
            self.manifestFile = manifestFile
            self.manifestObject = manifestObject
        }
    }
}
