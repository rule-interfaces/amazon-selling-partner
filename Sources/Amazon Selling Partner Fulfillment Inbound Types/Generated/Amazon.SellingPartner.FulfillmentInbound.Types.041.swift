import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListInboundPlansResponse: Hashable, Sendable, JSON.Coded {
        @Named("inboundPlans")
        public var inboundPlans: [Amazon.SellingPartner.FulfillmentInbound.InboundPlanSummary]?
        public var pagination: Amazon.SellingPartner.FulfillmentInbound.Pagination?

        public init(inboundPlans: [Amazon.SellingPartner.FulfillmentInbound.InboundPlanSummary]? = nil, pagination: Amazon.SellingPartner.FulfillmentInbound.Pagination? = nil) {
            self.inboundPlans = inboundPlans
            self.pagination = pagination
        }
    }
}
