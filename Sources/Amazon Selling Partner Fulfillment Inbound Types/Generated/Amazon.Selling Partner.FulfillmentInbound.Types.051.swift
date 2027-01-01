import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPrepDetailsResponse: Hashable, Sendable, JSON.Coded {
        @Named("mskuPrepDetails")
        public var mskuPrepDetails: [Amazon.`Selling Partner`.FulfillmentInbound.MskuPrepDetail]

        public init(mskuPrepDetails: [Amazon.`Selling Partner`.FulfillmentInbound.MskuPrepDetail]) {
            self.mskuPrepDetails = mskuPrepDetails
        }
    }
}
