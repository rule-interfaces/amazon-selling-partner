import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListExpectedPayoutsResponse: Hashable, Sendable, JSON.Coded {
        @Named("expectedPayouts")
        public var expectedPayouts: [Amazon.SellingPartner.Transfers.ExpectedPayout]?
        @Named("nextToken")
        public var nextToken: String?

        public init(expectedPayouts: [Amazon.SellingPartner.Transfers.ExpectedPayout]? = nil, nextToken: String? = nil) {
            self.expectedPayouts = expectedPayouts
            self.nextToken = nextToken
        }
    }
}
