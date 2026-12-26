public import Form
public import JSON

extension Pinecone {
    public static let origins: [String] = ["https://login.pinecone.io"]
}

extension Pinecone {
    public struct Alternatives<Output>: Sendable {
        let read: @Sendable (JSON) throws(JSON.Error) -> Output
        let write: @Sendable (Output) throws(JSON.Error) -> JSON

        public init(
            read: @escaping @Sendable (JSON) throws(JSON.Error) -> Output,
            write: @escaping @Sendable (Output) throws(JSON.Error) -> JSON
        ) {
            self.read = read
            self.write = write
        }
    }
}

extension Pinecone.Alternatives: JSON.Coding {
    public typealias Input = JSON.Span.Stream
    public typealias Buffer = [UInt8]
    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Output { try read(try JSON.coder.parse(&input)) }

    public func serialize(_ output: borrowing Output, into buffer: inout [UInt8]) throws(JSON.Error) {
        JSON.Encode.encode(try write(copy output).value, into: &buffer)
    }
}

extension Pinecone {
    public struct Joined<Element: Hashable & Sendable & Form.Coded>: Hashable, Sendable, ExpressibleByArrayLiteral {
        public var elements: [Element]

        public init(_ elements: [Element]) { self.elements = elements }

        public init(arrayLiteral elements: Element...) { self.elements = elements }
    }
}

extension Pinecone.Joined: Form.Coded {
    public struct Fields: Form.Coding, Hashable, Sendable {
        public init() {}
    }

    public static var fields: Fields { Fields() }
}

extension Pinecone.Joined.Fields {
    public typealias Input = Form.Node
    public typealias Output = Pinecone.Joined<Element>
    public typealias Buffer = Form.Node
    public typealias Failure = Form.Error

    public var shape: Form.Shape { .array(Element.fields.shape, .joined(by: ",")) }

    public func parse(_ input: inout Form.Node) throws(Form.Error) -> Pinecone.Joined<Element> {
        guard case .value(let text) = input else { throw .shape(path: [], expected: "a list joined by commas") }
        var elements: [Element] = []
        for part in text.split(separator: ",") {
            var node = Form.Node.value(String(part))
            elements.append(try Element.fields.parse(&node))
        }
        return .init(elements)
    }

    public func serialize(_ output: borrowing Pinecone.Joined<Element>, into buffer: inout Form.Node) throws(Form.Error) {
        var texts: [String] = []
        for element in output.elements {
            var written = Form.Node.empty
            try Element.fields.serialize(element, into: &written)
            guard case .value(let text) = written else { throw .shape(path: [], expected: "a single value") }
            texts.append(text)
        }
        buffer = texts.isEmpty ? .empty : .value(texts.joined(separator: ","))
    }
}
