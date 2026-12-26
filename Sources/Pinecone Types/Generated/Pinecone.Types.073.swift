public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncompatibleCollection: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var message: String
        public var minimumApiVersion: String?
        public var previewApiVersion: String?

        public init(name: String, message: String, minimumApiVersion: String? = nil, previewApiVersion: String? = nil) {
            self.name = name
            self.message = message
            self.minimumApiVersion = minimumApiVersion
            self.previewApiVersion = previewApiVersion
        }
    }
}
