public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleBindingInput: Hashable, Sendable, JSON.Coded {
        public var resourceType: String
        public var role: String
        public var resourceId: String?

        public init(resourceType: String, role: String, resourceId: String? = nil) {
            self.resourceType = resourceType
            self.role = role
            self.resourceId = resourceId
        }
    }
}
