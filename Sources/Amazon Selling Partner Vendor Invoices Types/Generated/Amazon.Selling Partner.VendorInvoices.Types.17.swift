public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditNoteDetails: Hashable, Sendable, JSON.Coded {
        @Named("referenceInvoiceNumber")
        public var referenceInvoiceNumber: String?
        @Named("originalInvoiceDate")
        public var originalInvoiceDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("debitNoteNumber")
        public var debitNoteNumber: String?
        @Named("returnsReferenceNumber")
        public var returnsReferenceNumber: String?
        @Named("goodsReturnDate")
        public var goodsReturnDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("rmaId")
        public var rmaId: String?
        @Named("coopReferenceNumber")
        public var coopReferenceNumber: String?
        @Named("consignorsReferenceNumber")
        public var consignorsReferenceNumber: String?

        public init(
            referenceInvoiceNumber: String? = nil,
            originalInvoiceDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            debitNoteNumber: String? = nil,
            returnsReferenceNumber: String? = nil,
            goodsReturnDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            rmaId: String? = nil,
            coopReferenceNumber: String? = nil,
            consignorsReferenceNumber: String? = nil
        ) {
            self.referenceInvoiceNumber = referenceInvoiceNumber
            self.originalInvoiceDate = originalInvoiceDate
            self.debitNoteNumber = debitNoteNumber
            self.returnsReferenceNumber = returnsReferenceNumber
            self.goodsReturnDate = goodsReturnDate
            self.rmaId = rmaId
            self.coopReferenceNumber = coopReferenceNumber
            self.consignorsReferenceNumber = consignorsReferenceNumber
        }
    }
}
