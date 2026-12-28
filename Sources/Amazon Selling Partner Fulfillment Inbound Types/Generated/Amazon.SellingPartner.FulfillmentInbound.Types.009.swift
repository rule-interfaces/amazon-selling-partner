public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListInboundPlanPalletsResponse: Hashable, Sendable, JSON.Coded {
        public var pallets: [Amazon.SellingPartner.FulfillmentInbound.Pallet]
        public var pagination: Amazon.SellingPartner.FulfillmentInbound.Pagination?

        public init(pallets: [Amazon.SellingPartner.FulfillmentInbound.Pallet], pagination: Amazon.SellingPartner.FulfillmentInbound.Pagination? = nil) {
            self.pallets = pallets
            self.pagination = pagination
        }
    }
}
