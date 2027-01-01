import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FBAInventory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnfulfillableQuantity: Hashable, Sendable, JSON.Coded {
        @Named("totalUnfulfillableQuantity")
        public var totalUnfulfillableQuantity: Int64?
        @Named("customerDamagedQuantity")
        public var customerDamagedQuantity: Int64?
        @Named("warehouseDamagedQuantity")
        public var warehouseDamagedQuantity: Int64?
        @Named("distributorDamagedQuantity")
        public var distributorDamagedQuantity: Int64?
        @Named("carrierDamagedQuantity")
        public var carrierDamagedQuantity: Int64?
        @Named("defectiveQuantity")
        public var defectiveQuantity: Int64?
        @Named("expiredQuantity")
        public var expiredQuantity: Int64?

        public init(
            totalUnfulfillableQuantity: Int64? = nil,
            customerDamagedQuantity: Int64? = nil,
            warehouseDamagedQuantity: Int64? = nil,
            distributorDamagedQuantity: Int64? = nil,
            carrierDamagedQuantity: Int64? = nil,
            defectiveQuantity: Int64? = nil,
            expiredQuantity: Int64? = nil
        ) {
            self.totalUnfulfillableQuantity = totalUnfulfillableQuantity
            self.customerDamagedQuantity = customerDamagedQuantity
            self.warehouseDamagedQuantity = warehouseDamagedQuantity
            self.distributorDamagedQuantity = distributorDamagedQuantity
            self.carrierDamagedQuantity = carrierDamagedQuantity
            self.defectiveQuantity = defectiveQuantity
            self.expiredQuantity = expiredQuantity
        }
    }
}
