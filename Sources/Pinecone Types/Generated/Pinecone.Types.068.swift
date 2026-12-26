public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchSemanticTextField: Hashable, Sendable, JSON.Coded {
        public let type: Pinecone.PatchSemanticTextField.TypeValue
        public var model: String?
        public var writeParameters: JSON?
        public var readParameters: JSON?

        public init(model: String? = nil, writeParameters: JSON? = nil, readParameters: JSON? = nil) {
            self.model = model
            self.writeParameters = writeParameters
            self.readParameters = readParameters
            self.type = .semanticText
        }

        private init(type: Pinecone.PatchSemanticTextField.TypeValue, model: String?, writeParameters: JSON?, readParameters: JSON?) {
            self.type = type
            self.model = model
            self.writeParameters = writeParameters
            self.readParameters = readParameters
        }
    }
}

extension Pinecone.PatchSemanticTextField.TypeValue {
    public var description: String { rawValue }
}

extension Pinecone.PatchSemanticTextField {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case semanticText = "semantic_text"
    }
}
