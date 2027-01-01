import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Finances {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SummaryResponse: Hashable, Sendable, JSON.Coded {
        public var summaries: [Amazon.`Selling Partner`.Finances.Summary]?
        @Named("nextToken")
        public var nextToken: String?

        public init(summaries: [Amazon.`Selling Partner`.Finances.Summary]? = nil, nextToken: String? = nil) {
            self.summaries = summaries
            self.nextToken = nextToken
        }
    }
}
