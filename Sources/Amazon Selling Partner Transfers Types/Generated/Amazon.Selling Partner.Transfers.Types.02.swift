import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPayoutsResponse: Hashable, Sendable, JSON.Coded {
        public var payouts: [Amazon.`Selling Partner`.Transfers.Payout]?
        @Named("nextToken")
        public var nextToken: String?

        public init(payouts: [Amazon.`Selling Partner`.Transfers.Payout]? = nil, nextToken: String? = nil) {
            self.payouts = payouts
            self.nextToken = nextToken
        }
    }
}
