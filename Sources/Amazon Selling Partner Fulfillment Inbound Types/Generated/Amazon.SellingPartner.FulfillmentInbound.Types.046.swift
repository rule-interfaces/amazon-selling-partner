import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListItemComplianceDetailsResponse: Hashable, Sendable, JSON.Coded {
        @Named("complianceDetails")
        public var complianceDetails: [Amazon.SellingPartner.FulfillmentInbound.ComplianceDetail]?

        public init(complianceDetails: [Amazon.SellingPartner.FulfillmentInbound.ComplianceDetail]? = nil) {
            self.complianceDetails = complianceDetails
        }
    }
}
