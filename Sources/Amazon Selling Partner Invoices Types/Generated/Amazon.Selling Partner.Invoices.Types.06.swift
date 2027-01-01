public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Invoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInvoicesExportResponse: Hashable, Sendable, JSON.Coded {
        public var export: Amazon.`Selling Partner`.Invoices.Export?

        public init(export: Amazon.`Selling Partner`.Invoices.Export? = nil) {
            self.export = export
        }
    }
}
