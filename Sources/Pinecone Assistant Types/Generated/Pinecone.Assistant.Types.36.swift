public import JSON
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageModel: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var mimeType: String
        public var data: String

        public init(type: String, mimeType: String, data: String) {
            self.type = type
            self.mimeType = mimeType
            self.data = data
        }
    }
}
