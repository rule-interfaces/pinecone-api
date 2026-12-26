public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportManifestEntry: Hashable, Sendable, JSON.Coded {
        public var src: String
        public var action: String
        public var out: [String]
        public var fmt: String
        public var reason: String
        public var bytes: Int64

        public init(src: String, action: String, out: [String], fmt: String, reason: String, bytes: Int64) {
            self.src = src
            self.action = action
            self.out = out
            self.fmt = fmt
            self.reason = reason
            self.bytes = bytes
        }
    }
}
