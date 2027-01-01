public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invoice: Hashable, Sendable, JSON.Coded {
        @Named("invoiceType")
        public var invoiceType: Amazon.`Selling Partner`.VendorInvoices.Invoice.InvoiceType
        public var id: String
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("remitToParty")
        public var remitToParty: Amazon.`Selling Partner`.VendorInvoices.PartyIdentification
        @Named("invoiceTotal")
        public var invoiceTotal: Amazon.`Selling Partner`.VendorInvoices.Money
        @Named("referenceNumber")
        public var referenceNumber: String?
        @Named("shipToParty")
        public var shipToParty: Amazon.`Selling Partner`.VendorInvoices.PartyIdentification?
        @Named("shipFromParty")
        public var shipFromParty: Amazon.`Selling Partner`.VendorInvoices.PartyIdentification?
        @Named("billToParty")
        public var billToParty: Amazon.`Selling Partner`.VendorInvoices.PartyIdentification?
        @Named("billFromParty")
        public var billFromParty: Amazon.`Selling Partner`.VendorInvoices.PartyIdentification?
        @Named("vatGroupParty")
        public var vatGroupParty: Amazon.`Selling Partner`.VendorInvoices.PartyIdentification?
        @Named("taxRepresentativeParty")
        public var taxRepresentativeParty: Amazon.`Selling Partner`.VendorInvoices.PartyIdentification?
        @Named("paymentTerms")
        public var paymentTerms: Amazon.`Selling Partner`.VendorInvoices.PaymentTerms?
        @Named("invoiceBaseAmount")
        public var invoiceBaseAmount: Amazon.`Selling Partner`.VendorInvoices.Money?
        @Named("taxPointDate")
        public var taxPointDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("taxDetails")
        public var taxDetails: [Amazon.`Selling Partner`.VendorInvoices.TaxDetails]?
        @Named("additionalDetails")
        public var additionalDetails: [Amazon.`Selling Partner`.VendorInvoices.AdditionalDetails]?
        @Named("chargeDetails")
        public var chargeDetails: [Amazon.`Selling Partner`.VendorInvoices.ChargeDetails]?
        @Named("allowanceDetails")
        public var allowanceDetails: [Amazon.`Selling Partner`.VendorInvoices.AllowanceDetails]?
        public var items: [Amazon.`Selling Partner`.VendorInvoices.InvoiceItem]?

        @inline(never)
        public init(
            invoiceType: Amazon.`Selling Partner`.VendorInvoices.Invoice.InvoiceType,
            id: String,
            date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            remitToParty: Amazon.`Selling Partner`.VendorInvoices.PartyIdentification,
            invoiceTotal: Amazon.`Selling Partner`.VendorInvoices.Money,
            referenceNumber: String? = nil,
            shipToParty: Amazon.`Selling Partner`.VendorInvoices.PartyIdentification? = nil,
            shipFromParty: Amazon.`Selling Partner`.VendorInvoices.PartyIdentification? = nil,
            billToParty: Amazon.`Selling Partner`.VendorInvoices.PartyIdentification? = nil,
            billFromParty: Amazon.`Selling Partner`.VendorInvoices.PartyIdentification? = nil,
            vatGroupParty: Amazon.`Selling Partner`.VendorInvoices.PartyIdentification? = nil,
            taxRepresentativeParty: Amazon.`Selling Partner`.VendorInvoices.PartyIdentification? = nil,
            paymentTerms: Amazon.`Selling Partner`.VendorInvoices.PaymentTerms? = nil,
            invoiceBaseAmount: Amazon.`Selling Partner`.VendorInvoices.Money? = nil,
            taxPointDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            taxDetails: [Amazon.`Selling Partner`.VendorInvoices.TaxDetails]? = nil,
            additionalDetails: [Amazon.`Selling Partner`.VendorInvoices.AdditionalDetails]? = nil,
            chargeDetails: [Amazon.`Selling Partner`.VendorInvoices.ChargeDetails]? = nil,
            allowanceDetails: [Amazon.`Selling Partner`.VendorInvoices.AllowanceDetails]? = nil,
            items: [Amazon.`Selling Partner`.VendorInvoices.InvoiceItem]? = nil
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

extension Amazon.`Selling Partner`.VendorInvoices.Invoice.InvoiceType {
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

extension Amazon.`Selling Partner`.VendorInvoices.Invoice {
    public enum InvoiceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invoice
        case creditNote
        case other(String)
    }
}
