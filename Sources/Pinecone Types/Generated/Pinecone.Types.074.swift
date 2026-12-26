public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAccount: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var nameId: String?

        public init(type: String, nameId: String? = nil) {
            self.type = type
            self.nameId = nameId
        }
    }
}
