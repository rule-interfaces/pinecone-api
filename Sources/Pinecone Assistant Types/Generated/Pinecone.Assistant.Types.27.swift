public import JSON

extension Pinecone.Assistant {
    public enum TypedReferenceModel: Hashable, Sendable, JSON.Coded {
        indirect case textReferenceModel(Pinecone.Assistant.TextReferenceModel)
        indirect case jsonReferenceModel(Pinecone.Assistant.JsonReferenceModel)
        indirect case markdownReferenceModel(Pinecone.Assistant.MarkdownReferenceModel)
        indirect case pdfReferenceModel(Pinecone.Assistant.PdfReferenceModel)
        indirect case docxReferenceModel(Pinecone.Assistant.DocxReferenceModel)
        case other(JSON)
    }
}

extension Pinecone.Assistant.TypedReferenceModel {
    public static var coder: Pinecone.Assistant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("pdf") { return .pdfReferenceModel(try Pinecone.Assistant.PdfReferenceModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("doc_x") { return .docxReferenceModel(try Pinecone.Assistant.DocxReferenceModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .textReferenceModel(try Pinecone.Assistant.TextReferenceModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("json") { return .jsonReferenceModel(try Pinecone.Assistant.JsonReferenceModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("markdown") { return .markdownReferenceModel(try Pinecone.Assistant.MarkdownReferenceModel.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textReferenceModel(let value): try Pinecone.Assistant.TextReferenceModel.coder.json(value)
                case .jsonReferenceModel(let value): try Pinecone.Assistant.JsonReferenceModel.coder.json(value)
                case .markdownReferenceModel(let value): try Pinecone.Assistant.MarkdownReferenceModel.coder.json(value)
                case .pdfReferenceModel(let value): try Pinecone.Assistant.PdfReferenceModel.coder.json(value)
                case .docxReferenceModel(let value): try Pinecone.Assistant.DocxReferenceModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
