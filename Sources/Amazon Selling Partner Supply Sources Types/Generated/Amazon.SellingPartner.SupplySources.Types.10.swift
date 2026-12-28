import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutboundCapability: Hashable, Sendable, JSON.Coded {
        @Named("isSupported")
        public var isSupported: Bool?
        @Named("operationalConfiguration")
        public var operationalConfiguration: Amazon.SellingPartner.SupplySources.OperationalConfiguration?
        @Named("returnLocation")
        public var returnLocation: Amazon.SellingPartner.SupplySources.ReturnLocation?
        @Named("deliveryChannel")
        public var deliveryChannel: Amazon.SellingPartner.SupplySources.DeliveryChannel?
        @Named("pickupChannel")
        public var pickupChannel: Amazon.SellingPartner.SupplySources.PickupChannel?

        @inline(never)
        public init(
            isSupported: Bool? = nil,
            operationalConfiguration: Amazon.SellingPartner.SupplySources.OperationalConfiguration? = nil,
            returnLocation: Amazon.SellingPartner.SupplySources.ReturnLocation? = nil,
            deliveryChannel: Amazon.SellingPartner.SupplySources.DeliveryChannel? = nil,
            pickupChannel: Amazon.SellingPartner.SupplySources.PickupChannel? = nil
        ) {
            self.isSupported = isSupported
            self.operationalConfiguration = operationalConfiguration
            self.returnLocation = returnLocation
            self.deliveryChannel = deliveryChannel
            self.pickupChannel = pickupChannel
        }
    }
}
