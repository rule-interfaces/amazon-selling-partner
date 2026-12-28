import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Finances {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SummaryResponse: Hashable, Sendable, JSON.Coded {
        public var summaries: [Amazon.SellingPartner.Finances.Summary]?
        @Named("nextToken")
        public var nextToken: String?

        public init(summaries: [Amazon.SellingPartner.Finances.Summary]? = nil, nextToken: String? = nil) {
            self.summaries = summaries
            self.nextToken = nextToken
        }
    }
}
