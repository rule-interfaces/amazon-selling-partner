public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceDetail: Hashable, Sendable, JSON.Coded {
        @Named("invoiceNumber")
        public var invoiceNumber: String
        @Named("invoiceDate")
        public var invoiceDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("remitToParty")
        public var remitToParty: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.PartyIdentification
        @Named("shipFromParty")
        public var shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.PartyIdentification
        @Named("invoiceTotal")
        public var invoiceTotal: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Money
        public var items: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.InvoiceItem]
        @Named("taxPointDate")
        public var taxPointDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deliveryDate")
        public var deliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("referenceNumber")
        public var referenceNumber: String?
        @Named("billToParty")
        public var billToParty: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.PartyIdentification?
        @Named("billFromParty")
        public var billFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.PartyIdentification?
        @Named("vatGroupParty")
        public var vatGroupParty: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.PartyIdentification?
        @Named("taxRepresentativeParty")
        public var taxRepresentativeParty: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.PartyIdentification?
        @Named("shipToParty")
        public var shipToParty: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.PartyIdentification?
        @Named("shipToCountryCode")
        public var shipToCountryCode: String?
        @Named("paymentTermsCode")
        public var paymentTermsCode: String?
        @Named("invoiceBaseAmount")
        public var invoiceBaseAmount: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Money?
        @Named("exchangeRate")
        public var exchangeRate: String?
        @Named("taxTotals")
        public var taxTotals: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.TaxDetail]?
        @Named("additionalDetails")
        public var additionalDetails: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.AdditionalDetails]?
        @Named("chargeDetails")
        public var chargeDetails: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.ChargeDetails]?
        @Named("allowanceDetails")
        public var allowanceDetails: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.AllowanceDetails]?

        @inline(never)
        public init(
            invoiceNumber: String,
            invoiceDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            remitToParty: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.PartyIdentification,
            shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.PartyIdentification,
            invoiceTotal: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Money,
            items: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.InvoiceItem],
            taxPointDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            referenceNumber: String? = nil,
            billToParty: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.PartyIdentification? = nil,
            billFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.PartyIdentification? = nil,
            vatGroupParty: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.PartyIdentification? = nil,
            taxRepresentativeParty: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.PartyIdentification? = nil,
            shipToParty: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.PartyIdentification? = nil,
            shipToCountryCode: String? = nil,
            paymentTermsCode: String? = nil,
            invoiceBaseAmount: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Money? = nil,
            exchangeRate: String? = nil,
            taxTotals: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.TaxDetail]? = nil,
            additionalDetails: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.AdditionalDetails]? = nil,
            chargeDetails: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.ChargeDetails]? = nil,
            allowanceDetails: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.AllowanceDetails]? = nil
        ) {
            self.invoiceNumber = invoiceNumber
            self.invoiceDate = invoiceDate
            self.remitToParty = remitToParty
            self.shipFromParty = shipFromParty
            self.invoiceTotal = invoiceTotal
            self.items = items
            self.taxPointDate = taxPointDate
            self.deliveryDate = deliveryDate
            self.referenceNumber = referenceNumber
            self.billToParty = billToParty
            self.billFromParty = billFromParty
            self.vatGroupParty = vatGroupParty
            self.taxRepresentativeParty = taxRepresentativeParty
            self.shipToParty = shipToParty
            self.shipToCountryCode = shipToCountryCode
            self.paymentTermsCode = paymentTermsCode
            self.invoiceBaseAmount = invoiceBaseAmount
            self.exchangeRate = exchangeRate
            self.taxTotals = taxTotals
            self.additionalDetails = additionalDetails
            self.chargeDetails = chargeDetails
            self.allowanceDetails = allowanceDetails
        }
    }
}
