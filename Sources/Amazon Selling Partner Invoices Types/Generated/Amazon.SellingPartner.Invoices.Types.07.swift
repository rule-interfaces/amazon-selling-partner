import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Invoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernmentInvoiceStatusResponse: Hashable, Sendable, JSON.Coded {
        @Named("invoiceErrors")
        public var invoiceErrors: [Amazon.SellingPartner.Invoices.InvoiceError]?
        @Named("invoiceExternalDocumentId")
        public var invoiceExternalDocumentId: String?
        public var status: Amazon.SellingPartner.Invoices.GovernmentInvoiceStatusResponse.Status?

        public init(
            invoiceErrors: [Amazon.SellingPartner.Invoices.InvoiceError]? = nil,
            invoiceExternalDocumentId: String? = nil,
            status: Amazon.SellingPartner.Invoices.GovernmentInvoiceStatusResponse.Status? = nil
        ) {
            self.invoiceErrors = invoiceErrors
            self.invoiceExternalDocumentId = invoiceExternalDocumentId
            self.status = status
        }
    }
}

extension Amazon.SellingPartner.Invoices.GovernmentInvoiceStatusResponse.Status {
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

extension Amazon.SellingPartner.Invoices.GovernmentInvoiceStatusResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case processing
        case success
        case error
        case other(String)
    }
}
