public import Pinecone_Assistant

extension Pinecone.Assistant.API {
    public enum Laws {}
}

extension Pinecone.Assistant.API.Laws {
    public static func reads(_ call: Pinecone.Assistant.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Pinecone.Assistant.API.router)
    }
}
