import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Invoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernmentInvoiceStatusResponse: Hashable, Sendable, JSON.Coded {
        @Named("invoiceErrors")
        public var invoiceErrors: [Amazon.`Selling Partner`.Invoices.InvoiceError]?
        @Named("invoiceExternalDocumentId")
        public var invoiceExternalDocumentId: String?
        public var status: Amazon.`Selling Partner`.Invoices.GovernmentInvoiceStatusResponse.Status?

        public init(
            invoiceErrors: [Amazon.`Selling Partner`.Invoices.InvoiceError]? = nil,
            invoiceExternalDocumentId: String? = nil,
            status: Amazon.`Selling Partner`.Invoices.GovernmentInvoiceStatusResponse.Status? = nil
        ) {
            self.invoiceErrors = invoiceErrors
            self.invoiceExternalDocumentId = invoiceExternalDocumentId
            self.status = status
        }
    }
}

extension Amazon.`Selling Partner`.Invoices.GovernmentInvoiceStatusResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROCESSING": .processing
            case "SUCCESS": .success
            case "ERROR": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .processing: "PROCESSING"
        case .success: "SUCCESS"
        case .error: "ERROR"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Invoices.GovernmentInvoiceStatusResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case processing
        case success
        case error
        case other(String)
    }
}
