public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncompatibleRestoreJob: Hashable, Sendable, JSON.Coded {
        public var restoreJobId: String
        public var message: String
        public var minimumApiVersion: String?
        public var previewApiVersion: String?

        public init(restoreJobId: String, message: String, minimumApiVersion: String? = nil, previewApiVersion: String? = nil) {
            self.restoreJobId = restoreJobId
            self.message = message
            self.minimumApiVersion = minimumApiVersion
            self.previewApiVersion = previewApiVersion
        }
    }
}
