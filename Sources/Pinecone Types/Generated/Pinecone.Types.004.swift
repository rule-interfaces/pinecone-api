public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BackupScheduleRequestSchedule: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var frequency: String

        public init(type: String, frequency: String) {
            self.type = type
            self.frequency = frequency
        }
    }
}
