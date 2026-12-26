import Coder_Macros
public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportValidationResult: Hashable, Sendable, JSON.Coded {
        @Named("importSuccesses")
        public var importSuccesses: Int64?
        @Named("importErrors")
        public var importErrors: Int64?

        public init(importSuccesses: Int64? = nil, importErrors: Int64? = nil) {
            self.importSuccesses = importSuccesses
            self.importErrors = importErrors
        }
    }
}
