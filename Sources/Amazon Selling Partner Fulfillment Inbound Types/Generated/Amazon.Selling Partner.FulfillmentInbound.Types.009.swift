public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListInboundPlanPalletsResponse: Hashable, Sendable, JSON.Coded {
        public var pallets: [Amazon.`Selling Partner`.FulfillmentInbound.Pallet]
        public var pagination: Amazon.`Selling Partner`.FulfillmentInbound.Pagination?

        public init(pallets: [Amazon.`Selling Partner`.FulfillmentInbound.Pallet], pagination: Amazon.`Selling Partner`.FulfillmentInbound.Pagination? = nil) {
            self.pallets = pallets
            self.pagination = pagination
        }
    }
}
