public import Pinecone_Evaluation

extension Pinecone.Evaluation.API {
    public enum Laws {}
}

extension Pinecone.Evaluation.API.Laws {
    public static func reads(_ call: Pinecone.Evaluation.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Pinecone.Evaluation.API.router)
    }
}
