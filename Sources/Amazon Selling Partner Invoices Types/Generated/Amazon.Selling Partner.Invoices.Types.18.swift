public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Invoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttributeOption: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var value: String?

        public init(description: String? = nil, value: String? = nil) {
            self.description = description
            self.value = value
        }
    }
}
