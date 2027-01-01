import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Region: Hashable, Sendable, JSON.Coded {
        @Named("countryCode")
        public var countryCode: String?
        public var state: String?
        @Named("warehouseId")
        public var warehouseId: String?

        public init(countryCode: String? = nil, state: String? = nil, warehouseId: String? = nil) {
            self.countryCode = countryCode
            self.state = state
            self.warehouseId = warehouseId
        }
    }
}
