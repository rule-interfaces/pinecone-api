public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelInfoSupportedParameter: Hashable, Sendable, JSON.Coded {
        public var parameter: String
        public var type: String
        public var valueType: String
        public var required: Bool
        public var allowedValues: [JSON]?
        public var min: Double?
        public var max: Double?
        public var `default`: JSON?

        public init(parameter: String, type: String, valueType: String, required: Bool, allowedValues: [JSON]? = nil, min: Double? = nil, max: Double? = nil, default: JSON? = nil) {
            self.parameter = parameter
            self.type = type
            self.valueType = valueType
            self.required = required
            self.allowedValues = allowedValues
            self.min = min
            self.max = max
            self.`default` = `default`
        }
    }
}
