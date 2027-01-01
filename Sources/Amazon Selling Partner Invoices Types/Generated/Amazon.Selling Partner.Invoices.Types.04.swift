public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Invoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionIdentifier: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var id: String?

        public init(name: String? = nil, id: String? = nil) {
            self.name = name
            self.id = id
        }
    }
}
