public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.DataKiosk.Economics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductIdentifier: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.`Selling Partner`.DataKiosk.Economics.ProductIdentifierType
        public var value: String

        public init(type: Amazon.`Selling Partner`.DataKiosk.Economics.ProductIdentifierType, value: String) {
            self.type = type
            self.value = value
        }
    }
}
