import Coder_Macros
public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        @Named("readUnits")
        public var readUnits: Int64?
        @Named("egressBytes")
        public var egressBytes: Int64?

        public init(readUnits: Int64? = nil, egressBytes: Int64? = nil) {
            self.readUnits = readUnits
            self.egressBytes = egressBytes
        }
    }
}
