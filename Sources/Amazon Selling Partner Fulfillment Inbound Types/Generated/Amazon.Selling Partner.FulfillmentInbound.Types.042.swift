import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateInboundPlanResponse: Hashable, Sendable, JSON.Coded {
        @Named("inboundPlanId")
        public var inboundPlanId: String
        @Named("operationId")
        public var operationId: String

        public init(inboundPlanId: String, operationId: String) {
            self.inboundPlanId = inboundPlanId
            self.operationId = operationId
        }
    }
}
