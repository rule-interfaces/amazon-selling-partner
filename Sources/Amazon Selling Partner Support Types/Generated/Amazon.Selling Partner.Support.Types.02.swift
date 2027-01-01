import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Support {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCasesResult: Hashable, Sendable, JSON.Coded {
        public var cases: [Amazon.`Selling Partner`.Support.Case]
        @Named("nextToken")
        public var nextToken: String?

        public init(cases: [Amazon.`Selling Partner`.Support.Case], nextToken: String? = nil) {
            self.cases = cases
            self.nextToken = nextToken
        }
    }
}
