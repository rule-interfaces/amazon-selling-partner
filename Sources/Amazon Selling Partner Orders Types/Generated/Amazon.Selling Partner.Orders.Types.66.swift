import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransitTimeInputDetails: Hashable, Sendable, JSON.Coded {
        public var carrier: String?
        @Named("shippingService")
        public var shippingService: String?

        public init(carrier: String? = nil, shippingService: String? = nil) {
            self.carrier = carrier
            self.shippingService = shippingService
        }
    }
}
