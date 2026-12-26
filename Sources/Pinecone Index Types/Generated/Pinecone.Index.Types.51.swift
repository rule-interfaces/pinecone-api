public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentFetchUsage: Hashable, Sendable, JSON.Coded {
        public var readUnits: Int32
        public var egressBytes: Int64?

        public init(readUnits: Int32, egressBytes: Int64? = nil) {
            self.readUnits = readUnits
            self.egressBytes = egressBytes
        }
    }
}
