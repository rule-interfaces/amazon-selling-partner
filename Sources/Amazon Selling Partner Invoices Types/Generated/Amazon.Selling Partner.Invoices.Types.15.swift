import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Invoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceError: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("errorCode")
        public var errorCode: String?

        public init(description: String? = nil, errorCode: String? = nil) {
            self.description = description
            self.errorCode = errorCode
        }
    }
}
