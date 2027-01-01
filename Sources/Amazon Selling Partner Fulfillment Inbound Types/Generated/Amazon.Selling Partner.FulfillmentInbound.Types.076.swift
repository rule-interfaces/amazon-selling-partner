import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentSource: Hashable, Sendable, JSON.Coded {
        @Named("sourceType")
        public var sourceType: String
        public var address: Amazon.`Selling Partner`.FulfillmentInbound.Address?

        public init(sourceType: String, address: Amazon.`Selling Partner`.FulfillmentInbound.Address? = nil) {
            self.sourceType = sourceType
            self.address = address
        }
    }
}
