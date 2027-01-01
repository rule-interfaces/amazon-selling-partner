import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListExpectedPayoutsResponse: Hashable, Sendable, JSON.Coded {
        @Named("expectedPayouts")
        public var expectedPayouts: [Amazon.`Selling Partner`.Transfers.ExpectedPayout]?
        @Named("nextToken")
        public var nextToken: String?

        public init(expectedPayouts: [Amazon.`Selling Partner`.Transfers.ExpectedPayout]? = nil, nextToken: String? = nil) {
            self.expectedPayouts = expectedPayouts
            self.nextToken = nextToken
        }
    }
}
