import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Invoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportInvoicesResponse: Hashable, Sendable, JSON.Coded {
        @Named("exportId")
        public var exportId: String?

        public init(exportId: String? = nil) {
            self.exportId = exportId
        }
    }
}
