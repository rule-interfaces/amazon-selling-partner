import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Invoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInvoicesExportsResponse: Hashable, Sendable, JSON.Coded {
        public var exports: [Amazon.`Selling Partner`.Invoices.Export]?
        @Named("nextToken")
        public var nextToken: String?

        public init(exports: [Amazon.`Selling Partner`.Invoices.Export]? = nil, nextToken: String? = nil) {
            self.exports = exports
            self.nextToken = nextToken
        }
    }
}
