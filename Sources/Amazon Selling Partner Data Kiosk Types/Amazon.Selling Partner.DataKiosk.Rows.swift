public import Byte
public import GraphQL_Interface
public import JSON

extension Amazon.`Selling Partner`.DataKiosk {
    public struct Rows<Row> {
        public let query: String

        let path: [String]

        let reader: GraphQL.Reader<[Row?]??>
    }
}

extension Amazon.`Selling Partner`.DataKiosk.Rows {
    public init<Query>(
        of root: GraphQL.Root<Query>,
        @GraphQL.Builder<Query> _ choose: (GraphQL.Fields<Query>) -> GraphQL.Choice<Query, [Row?]??>
    ) throws(JSON.Error) {
        let choice = choose(GraphQL.Fields())
        let operation = try choice.operation(of: root)
        query = "\(GraphQL.Definition.operation(operation))"
        reader = choice.reader()
        path = try Self.path(to: 2, in: operation.selections)
    }

    private static func path(to depth: Int, in selections: [GraphQL.Selection]) throws(JSON.Error) -> [String] {
        guard depth > 0 else { return [] }
        guard selections.count == 1, case .field(let field)? = selections.first else {
            throw .typeMismatch(expected: "one dataset in a query", got: "\(selections.count)")
        }
        return [field.key] + (try path(to: depth - 1, in: field.selections ?? []))
    }
}

extension Amazon.`Selling Partner`.DataKiosk.Rows {
    public func row(_ line: JSON) throws(JSON.Error) -> Row {
        let data = path.reversed().reduce(JSON.array([line])) { .object([($1, $0)]) }
        guard case .some(.some(let rows)) = try reader.read(data), case .some(.some(let row)) = rows.first else {
            throw .typeMismatch(expected: "a row", got: "null")
        }
        return row
    }

    public func rows(_ document: [Byte]) throws(JSON.Error) -> [Row] {
        let lines = JSON.ND.lines(document)
        var rows: [Row] = []
        rows.reserveCapacity(lines.count)
        for line in lines { rows.append(try row(try JSON.coder.parse(line.span))) }
        return rows
    }
}
