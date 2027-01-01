import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventoryDetails: Hashable, Sendable, JSON.Coded {
        @Named("availableDistributableQuantity")
        public var availableDistributableQuantity: Int64?
        @Named("replenishmentQuantity")
        public var replenishmentQuantity: Int64?
        @Named("reservedDistributableQuantity")
        public var reservedDistributableQuantity: Int64?

        public init(availableDistributableQuantity: Int64? = nil, replenishmentQuantity: Int64? = nil, reservedDistributableQuantity: Int64? = nil) {
            self.availableDistributableQuantity = availableDistributableQuantity
            self.replenishmentQuantity = replenishmentQuantity
            self.reservedDistributableQuantity = reservedDistributableQuantity
        }
    }
}
