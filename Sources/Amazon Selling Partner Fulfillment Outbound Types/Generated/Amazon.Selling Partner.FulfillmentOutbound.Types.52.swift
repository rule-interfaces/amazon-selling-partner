import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackagingService: Hashable, Sendable, JSON.Coded {
        @Named("packagingOption")
        public var packagingOption: String?
        public var overbox: String?
        @Named("packingSlip")
        public var packingSlip: Amazon.`Selling Partner`.FulfillmentOutbound.OrderPackingSlip?

        public init(packagingOption: String? = nil, overbox: String? = nil, packingSlip: Amazon.`Selling Partner`.FulfillmentOutbound.OrderPackingSlip? = nil) {
            self.packagingOption = packagingOption
            self.overbox = overbox
            self.packingSlip = packingSlip
        }
    }
}
