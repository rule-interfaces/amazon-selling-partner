import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPayoutsResponse: Hashable, Sendable, JSON.Coded {
        public var payouts: [Amazon.SellingPartner.Transfers.Payout]?
        @Named("nextToken")
        public var nextToken: String?

        public init(payouts: [Amazon.SellingPartner.Transfers.Payout]? = nil, nextToken: String? = nil) {
            self.payouts = payouts
            self.nextToken = nextToken
        }
    }
}
