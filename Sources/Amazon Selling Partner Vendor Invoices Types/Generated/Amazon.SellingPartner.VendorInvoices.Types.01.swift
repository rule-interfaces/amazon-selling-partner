public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.VendorInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invoice: Hashable, Sendable, JSON.Coded {
        @Named("invoiceType")
        public var invoiceType: Amazon.SellingPartner.VendorInvoices.Invoice.InvoiceType
        public var id: String
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("remitToParty")
        public var remitToParty: Amazon.SellingPartner.VendorInvoices.PartyIdentification
        @Named("invoiceTotal")
        public var invoiceTotal: Amazon.SellingPartner.VendorInvoices.Money
        @Named("referenceNumber")
        public var referenceNumber: String?
        @Named("shipToParty")
        public var shipToParty: Amazon.SellingPartner.VendorInvoices.PartyIdentification?
        @Named("shipFromParty")
        public var shipFromParty: Amazon.SellingPartner.VendorInvoices.PartyIdentification?
        @Named("billToParty")
        public var billToParty: Amazon.SellingPartner.VendorInvoices.PartyIdentification?
        @Named("billFromParty")
        public var billFromParty: Amazon.SellingPartner.VendorInvoices.PartyIdentification?
        @Named("vatGroupParty")
        public var vatGroupParty: Amazon.SellingPartner.VendorInvoices.PartyIdentification?
        @Named("taxRepresentativeParty")
        public var taxRepresentativeParty: Amazon.SellingPartner.VendorInvoices.PartyIdentification?
        @Named("paymentTerms")
        public var paymentTerms: Amazon.SellingPartner.VendorInvoices.PaymentTerms?
        @Named("invoiceBaseAmount")
        public var invoiceBaseAmount: Amazon.SellingPartner.VendorInvoices.Money?
        @Named("taxPointDate")
        public var taxPointDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("taxDetails")
        public var taxDetails: [Amazon.SellingPartner.VendorInvoices.TaxDetails]?
        @Named("additionalDetails")
        public var additionalDetails: [Amazon.SellingPartner.VendorInvoices.AdditionalDetails]?
        @Named("chargeDetails")
        public var chargeDetails: [Amazon.SellingPartner.VendorInvoices.ChargeDetails]?
        @Named("allowanceDetails")
        public var allowanceDetails: [Amazon.SellingPartner.VendorInvoices.AllowanceDetails]?
        public var items: [Amazon.SellingPartner.VendorInvoices.InvoiceItem]?

        @inline(never)
        public init(
            invoiceType: Amazon.SellingPartner.VendorInvoices.Invoice.InvoiceType,
            id: String,
            date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            remitToParty: Amazon.SellingPartner.VendorInvoices.PartyIdentification,
            invoiceTotal: Amazon.SellingPartner.VendorInvoices.Money,
            referenceNumber: String? = nil,
            shipToParty: Amazon.SellingPartner.VendorInvoices.PartyIdentification? = nil,
            shipFromParty: Amazon.SellingPartner.VendorInvoices.PartyIdentification? = nil,
            billToParty: Amazon.SellingPartner.VendorInvoices.PartyIdentification? = nil,
            billFromParty: Amazon.SellingPartner.VendorInvoices.PartyIdentification? = nil,
            vatGroupParty: Amazon.SellingPartner.VendorInvoices.PartyIdentification? = nil,
            taxRepresentativeParty: Amazon.SellingPartner.VendorInvoices.PartyIdentification? = nil,
            paymentTerms: Amazon.SellingPartner.VendorInvoices.PaymentTerms? = nil,
            invoiceBaseAmount: Amazon.SellingPartner.VendorInvoices.Money? = nil,
            taxPointDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            taxDetails: [Amazon.SellingPartner.VendorInvoices.TaxDetails]? = nil,
            additionalDetails: [Amazon.SellingPartner.VendorInvoices.AdditionalDetails]? = nil,
            chargeDetails: [Amazon.SellingPartner.VendorInvoices.ChargeDetails]? = nil,
            allowanceDetails: [Amazon.SellingPartner.VendorInvoices.AllowanceDetails]? = nil,
            items: [Amazon.SellingPartner.VendorInvoices.InvoiceItem]? = nil
        ) {
            self.invoiceType = invoiceType
            self.id = id
            self.date = date
            self.remitToParty = remitToParty
            self.invoiceTotal = invoiceTotal
            self.referenceNumber = referenceNumber
            self.shipToParty = shipToParty
            self.shipFromParty = shipFromParty
            self.billToParty = billToParty
            self.billFromParty = billFromParty
            self.vatGroupParty = vatGroupParty
            self.taxRepresentativeParty = taxRepresentativeParty
            self.paymentTerms = paymentTerms
            self.invoiceBaseAmount = invoiceBaseAmount
            self.taxPointDate = taxPointDate
            self.taxDetails = taxDetails
            self.additionalDetails = additionalDetails
            self.chargeDetails = chargeDetails
            self.allowanceDetails = allowanceDetails
            self.items = items
        }
    }
}

extension Amazon.SellingPartner.VendorInvoices.Invoice.InvoiceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Invoice": .invoice
            case "CreditNote": .creditNote
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invoice: "Invoice"
        case .creditNote: "CreditNote"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.VendorInvoices.Invoice {
    public enum InvoiceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invoice
        case creditNote
        case other(String)
    }
}
