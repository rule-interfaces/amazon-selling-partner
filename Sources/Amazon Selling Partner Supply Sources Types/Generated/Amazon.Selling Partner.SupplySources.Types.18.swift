import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PickupChannel: Hashable, Sendable, JSON.Coded {
        @Named("inventoryHoldPeriod")
        public var inventoryHoldPeriod: Amazon.`Selling Partner`.SupplySources.Duration?
        @Named("isSupported")
        public var isSupported: Bool?
        @Named("operationalConfiguration")
        public var operationalConfiguration: Amazon.`Selling Partner`.SupplySources.OperationalConfiguration?
        @Named("inStorePickupConfiguration")
        public var inStorePickupConfiguration: Amazon.`Selling Partner`.SupplySources.InStorePickupConfiguration?
        @Named("curbsidePickupConfiguration")
        public var curbsidePickupConfiguration: Amazon.`Selling Partner`.SupplySources.CurbsidePickupConfiguration?

        @inline(never)
        public init(
            inventoryHoldPeriod: Amazon.`Selling Partner`.SupplySources.Duration? = nil,
            isSupported: Bool? = nil,
            operationalConfiguration: Amazon.`Selling Partner`.SupplySources.OperationalConfiguration? = nil,
            inStorePickupConfiguration: Amazon.`Selling Partner`.SupplySources.InStorePickupConfiguration? = nil,
            curbsidePickupConfiguration: Amazon.`Selling Partner`.SupplySources.CurbsidePickupConfiguration? = nil
        ) {
            self.inventoryHoldPeriod = inventoryHoldPeriod
            self.isSupported = isSupported
            self.operationalConfiguration = operationalConfiguration
            self.inStorePickupConfiguration = inStorePickupConfiguration
            self.curbsidePickupConfiguration = curbsidePickupConfiguration
        }
    }
}
