import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ShipmentInvoicing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxClassification: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Value")
        public var value: String?

        public init(name: String? = nil, value: String? = nil) {
            self.name = name
            self.value = value
        }
    }
}
