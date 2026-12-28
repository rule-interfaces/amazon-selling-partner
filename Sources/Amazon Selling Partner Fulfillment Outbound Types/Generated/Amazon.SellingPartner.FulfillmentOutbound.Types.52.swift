import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackagingService: Hashable, Sendable, JSON.Coded {
        @Named("packagingOption")
        public var packagingOption: String?
        public var overbox: String?
        @Named("packingSlip")
        public var packingSlip: Amazon.SellingPartner.FulfillmentOutbound.OrderPackingSlip?

        public init(packagingOption: String? = nil, overbox: String? = nil, packingSlip: Amazon.SellingPartner.FulfillmentOutbound.OrderPackingSlip? = nil) {
            self.packagingOption = packagingOption
            self.overbox = overbox
            self.packingSlip = packingSlip
        }
    }
}
