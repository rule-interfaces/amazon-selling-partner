import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FBAInventory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventoryDetails: Hashable, Sendable, JSON.Coded {
        @Named("fulfillableQuantity")
        public var fulfillableQuantity: Int64?
        @Named("inboundWorkingQuantity")
        public var inboundWorkingQuantity: Int64?
        @Named("inboundShippedQuantity")
        public var inboundShippedQuantity: Int64?
        @Named("inboundReceivingQuantity")
        public var inboundReceivingQuantity: Int64?
        @Named("reservedQuantity")
        public var reservedQuantity: Amazon.`Selling Partner`.FBAInventory.ReservedQuantity?
        @Named("researchingQuantity")
        public var researchingQuantity: Amazon.`Selling Partner`.FBAInventory.ResearchingQuantity?
        @Named("unfulfillableQuantity")
        public var unfulfillableQuantity: Amazon.`Selling Partner`.FBAInventory.UnfulfillableQuantity?

        public init(
            fulfillableQuantity: Int64? = nil,
            inboundWorkingQuantity: Int64? = nil,
            inboundShippedQuantity: Int64? = nil,
            inboundReceivingQuantity: Int64? = nil,
            reservedQuantity: Amazon.`Selling Partner`.FBAInventory.ReservedQuantity? = nil,
            researchingQuantity: Amazon.`Selling Partner`.FBAInventory.ResearchingQuantity? = nil,
            unfulfillableQuantity: Amazon.`Selling Partner`.FBAInventory.UnfulfillableQuantity? = nil
        ) {
            self.fulfillableQuantity = fulfillableQuantity
            self.inboundWorkingQuantity = inboundWorkingQuantity
            self.inboundShippedQuantity = inboundShippedQuantity
            self.inboundReceivingQuantity = inboundReceivingQuantity
            self.reservedQuantity = reservedQuantity
            self.researchingQuantity = researchingQuantity
            self.unfulfillableQuantity = unfulfillableQuantity
        }
    }
}
