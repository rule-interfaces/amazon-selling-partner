public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchOperation: Hashable, Sendable, JSON.Coded {
        public var op: Amazon.SellingPartner.ListingsItems.PatchOperation.Op
        public var path: String
        public var value: [JSON]?

        public init(op: Amazon.SellingPartner.ListingsItems.PatchOperation.Op, path: String, value: [JSON]? = nil) {
            self.op = op
            self.path = path
            self.value = value
        }
    }
}

extension Amazon.SellingPartner.ListingsItems.PatchOperation.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "replace": .replace
            case "merge": .merge
            case "delete": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .replace: "replace"
        case .merge: "merge"
        case .delete: "delete"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.ListingsItems.PatchOperation {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case replace
        case merge
        case delete
        case other(String)
    }
}
