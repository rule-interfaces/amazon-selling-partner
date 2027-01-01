public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Invoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invoice: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("errorCode")
        public var errorCode: String?
        @Named("externalInvoiceId")
        public var externalInvoiceId: String?
        @Named("govResponse")
        public var govResponse: String?
        public var id: String?
        @Named("invoiceType")
        public var invoiceType: String?
        public var series: String?
        public var status: String?
        @Named("transactionIds")
        public var transactionIds: [Amazon.`Selling Partner`.Invoices.TransactionIdentifier]?
        @Named("transactionType")
        public var transactionType: String?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            errorCode: String? = nil,
            externalInvoiceId: String? = nil,
            govResponse: String? = nil,
            id: String? = nil,
            invoiceType: String? = nil,
            series: String? = nil,
            status: String? = nil,
            transactionIds: [Amazon.`Selling Partner`.Invoices.TransactionIdentifier]? = nil,
            transactionType: String? = nil
        ) {
            self.date = date
            self.errorCode = errorCode
            self.externalInvoiceId = externalInvoiceId
            self.govResponse = govResponse
            self.id = id
            self.invoiceType = invoiceType
            self.series = series
            self.status = status
            self.transactionIds = transactionIds
            self.transactionType = transactionType
        }
    }
}
