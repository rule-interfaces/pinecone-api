public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceStats: Hashable, Sendable, JSON.Coded {
        public var fileCount: Int64
        public var dirCount: Int64
        public var totalSize: Int64
        public var maxFilesPerContext: Int64?
        public var maxBytesPerContext: Int64?
        public var maxBytesPerFile: Int64?
        public var usedFiles: Int64?
        public var usedBytes: Int64?

        public init(
            fileCount: Int64,
            dirCount: Int64,
            totalSize: Int64,
            maxFilesPerContext: Int64? = nil,
            maxBytesPerContext: Int64? = nil,
            maxBytesPerFile: Int64? = nil,
            usedFiles: Int64? = nil,
            usedBytes: Int64? = nil
        ) {
            self.fileCount = fileCount
            self.dirCount = dirCount
            self.totalSize = totalSize
            self.maxFilesPerContext = maxFilesPerContext
            self.maxBytesPerContext = maxBytesPerContext
            self.maxBytesPerFile = maxBytesPerFile
            self.usedFiles = usedFiles
            self.usedBytes = usedBytes
        }
    }
}
