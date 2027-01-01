import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentServiceLevel: Hashable, Sendable, JSON.Coded {
        @Named("serviceTier")
        public var serviceTier: String?

        public init(serviceTier: String? = nil) {
            self.serviceTier = serviceTier
        }
    }
}
