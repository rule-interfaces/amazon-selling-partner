import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListReturnReasonCodesResult: Hashable, Sendable, JSON.Coded {
        @Named("reasonCodeDetails")
        public var reasonCodeDetails: [Amazon.SellingPartner.FulfillmentOutboundV2020.ReasonCodeDetails]?

        public init(reasonCodeDetails: [Amazon.SellingPartner.FulfillmentOutboundV2020.ReasonCodeDetails]? = nil) {
            self.reasonCodeDetails = reasonCodeDetails
        }
    }
}
