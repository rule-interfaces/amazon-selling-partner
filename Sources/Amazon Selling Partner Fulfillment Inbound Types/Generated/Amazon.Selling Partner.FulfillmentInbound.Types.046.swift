import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListItemComplianceDetailsResponse: Hashable, Sendable, JSON.Coded {
        @Named("complianceDetails")
        public var complianceDetails: [Amazon.`Selling Partner`.FulfillmentInbound.ComplianceDetail]?

        public init(complianceDetails: [Amazon.`Selling Partner`.FulfillmentInbound.ComplianceDetail]? = nil) {
            self.complianceDetails = complianceDetails
        }
    }
}
