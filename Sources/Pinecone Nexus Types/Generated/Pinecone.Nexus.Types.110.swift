public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportLimits: Hashable, Sendable, JSON.Coded {
        public var allowArchives: Bool?
        public var allowedExtensions: [String]?
        public var remainingFiles: Int64?
        public var remainingBytes: Int64?
        public var maxFileBytes: Int64?

        public init(allowArchives: Bool? = nil, allowedExtensions: [String]? = nil, remainingFiles: Int64? = nil, remainingBytes: Int64? = nil, maxFileBytes: Int64? = nil) {
            self.allowArchives = allowArchives
            self.allowedExtensions = allowedExtensions
            self.remainingFiles = remainingFiles
            self.remainingBytes = remainingBytes
            self.maxFileBytes = maxFileBytes
        }
    }
}
