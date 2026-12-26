public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelInfo: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var shortDescription: String
        public var type: String
        public var modalities: [String]
        public var maxSequenceLength: Int32
        public var maxBatchSize: Int32
        public var providerName: String
        public var supportedParameters: [Pinecone.ModelInfoSupportedParameter]
        public var vectorType: String?
        public var defaultDimension: Int32?
        public var supportedDimensions: [Int32]?
        public var supportedMetrics: [String]?
        public var supportedOn: [String]?

        public init(
            model: String,
            shortDescription: String,
            type: String,
            modalities: [String],
            maxSequenceLength: Int32,
            maxBatchSize: Int32,
            providerName: String,
            supportedParameters: [Pinecone.ModelInfoSupportedParameter],
            vectorType: String? = nil,
            defaultDimension: Int32? = nil,
            supportedDimensions: [Int32]? = nil,
            supportedMetrics: [String]? = nil,
            supportedOn: [String]? = nil
        ) {
            self.model = model
            self.shortDescription = shortDescription
            self.type = type
            self.modalities = modalities
            self.maxSequenceLength = maxSequenceLength
            self.maxBatchSize = maxBatchSize
            self.providerName = providerName
            self.supportedParameters = supportedParameters
            self.vectorType = vectorType
            self.defaultDimension = defaultDimension
            self.supportedDimensions = supportedDimensions
            self.supportedMetrics = supportedMetrics
            self.supportedOn = supportedOn
        }
    }
}
