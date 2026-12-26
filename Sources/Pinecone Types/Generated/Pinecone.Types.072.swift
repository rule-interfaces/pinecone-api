public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncompatibleConversionJob: Hashable, Sendable, JSON.Coded {
        public var conversionJobId: String
        public var message: String
        public var minimumApiVersion: String?
        public var previewApiVersion: String?

        public init(conversionJobId: String, message: String, minimumApiVersion: String? = nil, previewApiVersion: String? = nil) {
            self.conversionJobId = conversionJobId
            self.message = message
            self.minimumApiVersion = minimumApiVersion
            self.previewApiVersion = previewApiVersion
        }
    }
}
