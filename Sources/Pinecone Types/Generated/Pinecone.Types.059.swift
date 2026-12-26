public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncompatibleBackupSchedule: Hashable, Sendable, JSON.Coded {
        public var scheduleId: String
        public var message: String
        public var minimumApiVersion: String?
        public var previewApiVersion: String?

        public init(scheduleId: String, message: String, minimumApiVersion: String? = nil, previewApiVersion: String? = nil) {
            self.scheduleId = scheduleId
            self.message = message
            self.minimumApiVersion = minimumApiVersion
            self.previewApiVersion = previewApiVersion
        }
    }
}
