public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.EasyShip {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceData: Hashable, Sendable, JSON.Coded {
        @Named("invoiceNumber")
        public var invoiceNumber: String
        @Named("invoiceDate")
        public var invoiceDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(invoiceNumber: String, invoiceDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.invoiceNumber = invoiceNumber
            self.invoiceDate = invoiceDate
        }
    }
}
