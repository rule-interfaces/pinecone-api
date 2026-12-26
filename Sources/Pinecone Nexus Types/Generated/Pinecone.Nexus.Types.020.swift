public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileStats: Hashable, Sendable, JSON.Coded {
        public var fileCount: Int64
        public var dirCount: Int64
        public var totalSize: Int64

        public init(fileCount: Int64, dirCount: Int64, totalSize: Int64) {
            self.fileCount = fileCount
            self.dirCount = dirCount
            self.totalSize = totalSize
        }
    }
}
