import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListInboundPlansResponse: Hashable, Sendable, JSON.Coded {
        @Named("inboundPlans")
        public var inboundPlans: [Amazon.`Selling Partner`.FulfillmentInbound.InboundPlanSummary]?
        public var pagination: Amazon.`Selling Partner`.FulfillmentInbound.Pagination?

        public init(inboundPlans: [Amazon.`Selling Partner`.FulfillmentInbound.InboundPlanSummary]? = nil, pagination: Amazon.`Selling Partner`.FulfillmentInbound.Pagination? = nil) {
            self.inboundPlans = inboundPlans
            self.pagination = pagination
        }
    }
}
