import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutboundCapability: Hashable, Sendable, JSON.Coded {
        @Named("isSupported")
        public var isSupported: Bool?
        @Named("operationalConfiguration")
        public var operationalConfiguration: Amazon.`Selling Partner`.SupplySources.OperationalConfiguration?
        @Named("returnLocation")
        public var returnLocation: Amazon.`Selling Partner`.SupplySources.ReturnLocation?
        @Named("deliveryChannel")
        public var deliveryChannel: Amazon.`Selling Partner`.SupplySources.DeliveryChannel?
        @Named("pickupChannel")
        public var pickupChannel: Amazon.`Selling Partner`.SupplySources.PickupChannel?

        @inline(never)
        public init(
            isSupported: Bool? = nil,
            operationalConfiguration: Amazon.`Selling Partner`.SupplySources.OperationalConfiguration? = nil,
            returnLocation: Amazon.`Selling Partner`.SupplySources.ReturnLocation? = nil,
            deliveryChannel: Amazon.`Selling Partner`.SupplySources.DeliveryChannel? = nil,
            pickupChannel: Amazon.`Selling Partner`.SupplySources.PickupChannel? = nil
        ) {
            self.isSupported = isSupported
            self.operationalConfiguration = operationalConfiguration
            self.returnLocation = returnLocation
            self.deliveryChannel = deliveryChannel
            self.pickupChannel = pickupChannel
        }
    }
}
