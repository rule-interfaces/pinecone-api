public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEmbedConfig: Hashable, Sendable, JSON.Coded {
        public var model: String?
        public var dimension: Int32?
        public var processingLocation: String?
        public var metric: String?
        public var writeParameters: JSON?
        public var readParameters: JSON?

        public init(model: String? = nil, dimension: Int32? = nil, processingLocation: String? = nil, metric: String? = nil, writeParameters: JSON? = nil, readParameters: JSON? = nil) {
            self.model = model
            self.dimension = dimension
            self.processingLocation = processingLocation
            self.metric = metric
            self.writeParameters = writeParameters
            self.readParameters = readParameters
        }
    }
}
