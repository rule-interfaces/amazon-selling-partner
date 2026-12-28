import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PickupChannel: Hashable, Sendable, JSON.Coded {
        @Named("inventoryHoldPeriod")
        public var inventoryHoldPeriod: Amazon.SellingPartner.SupplySources.Duration?
        @Named("isSupported")
        public var isSupported: Bool?
        @Named("operationalConfiguration")
        public var operationalConfiguration: Amazon.SellingPartner.SupplySources.OperationalConfiguration?
        @Named("inStorePickupConfiguration")
        public var inStorePickupConfiguration: Amazon.SellingPartner.SupplySources.InStorePickupConfiguration?
        @Named("curbsidePickupConfiguration")
        public var curbsidePickupConfiguration: Amazon.SellingPartner.SupplySources.CurbsidePickupConfiguration?

        @inline(never)
        public init(
            inventoryHoldPeriod: Amazon.SellingPartner.SupplySources.Duration? = nil,
            isSupported: Bool? = nil,
            operationalConfiguration: Amazon.SellingPartner.SupplySources.OperationalConfiguration? = nil,
            inStorePickupConfiguration: Amazon.SellingPartner.SupplySources.InStorePickupConfiguration? = nil,
            curbsidePickupConfiguration: Amazon.SellingPartner.SupplySources.CurbsidePickupConfiguration? = nil
        ) {
            self.inventoryHoldPeriod = inventoryHoldPeriod
            self.isSupported = isSupported
            self.operationalConfiguration = operationalConfiguration
            self.inStorePickupConfiguration = inStorePickupConfiguration
            self.curbsidePickupConfiguration = curbsidePickupConfiguration
        }
    }
}
