public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncompatibleBackup: Hashable, Sendable, JSON.Coded {
        public var backupId: String
        public var message: String
        public var minimumApiVersion: String?
        public var previewApiVersion: String?

        public init(backupId: String, message: String, minimumApiVersion: String? = nil, previewApiVersion: String? = nil) {
            self.backupId = backupId
            self.message = message
            self.minimumApiVersion = minimumApiVersion
            self.previewApiVersion = previewApiVersion
        }
    }
}
