public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoginResult: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var principal: String
        public var projectId: String
        public var projectName: String

        public init(token: String, principal: String, projectId: String, projectName: String) {
            self.token = token
            self.principal = principal
            self.projectId = projectId
            self.projectName = projectName
        }
    }
}
