import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FBAInventory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReservedQuantity: Hashable, Sendable, JSON.Coded {
        @Named("totalReservedQuantity")
        public var totalReservedQuantity: Int64?
        @Named("pendingCustomerOrderQuantity")
        public var pendingCustomerOrderQuantity: Int64?
        @Named("pendingTransshipmentQuantity")
        public var pendingTransshipmentQuantity: Int64?
        @Named("fcProcessingQuantity")
        public var fcProcessingQuantity: Int64?

        public init(totalReservedQuantity: Int64? = nil, pendingCustomerOrderQuantity: Int64? = nil, pendingTransshipmentQuantity: Int64? = nil, fcProcessingQuantity: Int64? = nil) {
            self.totalReservedQuantity = totalReservedQuantity
            self.pendingCustomerOrderQuantity = pendingCustomerOrderQuantity
            self.pendingTransshipmentQuantity = pendingTransshipmentQuantity
            self.fcProcessingQuantity = fcProcessingQuantity
        }
    }
}
