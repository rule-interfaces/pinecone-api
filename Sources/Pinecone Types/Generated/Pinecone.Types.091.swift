public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseEmbedConfig: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var dimension: Int32
        public var metric: String
        public var writeParameters: JSON
        public var readParameters: JSON
        public var processingLocation: String?

        public init(model: String, dimension: Int32, metric: String, writeParameters: JSON, readParameters: JSON, processingLocation: String? = nil) {
            self.model = model
            self.dimension = dimension
            self.metric = metric
            self.writeParameters = writeParameters
            self.readParameters = readParameters
            self.processingLocation = processingLocation
        }
    }
}
