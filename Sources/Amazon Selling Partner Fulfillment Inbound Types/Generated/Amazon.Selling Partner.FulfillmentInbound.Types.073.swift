import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentDestination: Hashable, Sendable, JSON.Coded {
        @Named("destinationType")
        public var destinationType: String
        public var address: Amazon.`Selling Partner`.FulfillmentInbound.Address?
        @Named("warehouseId")
        public var warehouseId: String?

        public init(destinationType: String, address: Amazon.`Selling Partner`.FulfillmentInbound.Address? = nil, warehouseId: String? = nil) {
            self.destinationType = destinationType
            self.address = address
            self.warehouseId = warehouseId
        }
    }
}
