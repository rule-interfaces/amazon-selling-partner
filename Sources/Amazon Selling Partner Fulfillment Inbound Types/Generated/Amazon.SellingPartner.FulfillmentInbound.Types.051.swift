import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPrepDetailsResponse: Hashable, Sendable, JSON.Coded {
        @Named("mskuPrepDetails")
        public var mskuPrepDetails: [Amazon.SellingPartner.FulfillmentInbound.MskuPrepDetail]

        public init(mskuPrepDetails: [Amazon.SellingPartner.FulfillmentInbound.MskuPrepDetail]) {
            self.mskuPrepDetails = mskuPrepDetails
        }
    }
}
