public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Invoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInvoicesExportResponse: Hashable, Sendable, JSON.Coded {
        public var export: Amazon.SellingPartner.Invoices.Export?

        public init(export: Amazon.SellingPartner.Invoices.Export? = nil) {
            self.export = export
        }
    }
}
