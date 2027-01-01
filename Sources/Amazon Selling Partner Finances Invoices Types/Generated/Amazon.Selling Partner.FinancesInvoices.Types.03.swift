public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceHeader: Hashable, Sendable, JSON.Coded {
        @Named("invoiceNumber")
        public var invoiceNumber: String
        @Named("invoiceStatus")
        public var invoiceStatus: Amazon.`Selling Partner`.FinancesInvoices.InvoiceHeader.InvoiceStatus
        @Named("invoiceType")
        public var invoiceType: Amazon.`Selling Partner`.FinancesInvoices.InvoiceHeader.InvoiceType
        public var payer: Amazon.`Selling Partner`.FinancesInvoices.PartnerMetadata
        public var payee: Amazon.`Selling Partner`.FinancesInvoices.PartnerMetadata
        @Named("invoiceIdentifier")
        public var invoiceIdentifier: String
        @Named("issueDate")
        public var issueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("invoiceAmount")
        public var invoiceAmount: Amazon.`Selling Partner`.FinancesInvoices.Currency
        @Named("creationDate")
        public var creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("lastUpdatedDate")
        public var lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("billingPeriod")
        public var billingPeriod: Amazon.`Selling Partner`.FinancesInvoices.BillingPeriod?
        @Named("dueDate")
        public var dueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("paymentTerms")
        public var paymentTerms: String?
        @Named("invoiceAmountBreakdowns")
        public var invoiceAmountBreakdowns: [Amazon.`Selling Partner`.FinancesInvoices.Breakdown]?
        @Named("invoiceSettlementBreakdowns")
        public var invoiceSettlementBreakdowns: [Amazon.`Selling Partner`.FinancesInvoices.Breakdown]?
        @Named("relatedIdentifiers")
        public var relatedIdentifiers: [Amazon.`Selling Partner`.FinancesInvoices.RelatedIdentifier]?

        public init(
            invoiceNumber: String,
            invoiceStatus: Amazon.`Selling Partner`.FinancesInvoices.InvoiceHeader.InvoiceStatus,
            invoiceType: Amazon.`Selling Partner`.FinancesInvoices.InvoiceHeader.InvoiceType,
            payer: Amazon.`Selling Partner`.FinancesInvoices.PartnerMetadata,
            payee: Amazon.`Selling Partner`.FinancesInvoices.PartnerMetadata,
            invoiceIdentifier: String,
            issueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            invoiceAmount: Amazon.`Selling Partner`.FinancesInvoices.Currency,
            creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            billingPeriod: Amazon.`Selling Partner`.FinancesInvoices.BillingPeriod? = nil,
            dueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            paymentTerms: String? = nil,
            invoiceAmountBreakdowns: [Amazon.`Selling Partner`.FinancesInvoices.Breakdown]? = nil,
            invoiceSettlementBreakdowns: [Amazon.`Selling Partner`.FinancesInvoices.Breakdown]? = nil,
            relatedIdentifiers: [Amazon.`Selling Partner`.FinancesInvoices.RelatedIdentifier]? = nil
        ) {
            self.invoiceNumber = invoiceNumber
            self.invoiceStatus = invoiceStatus
            self.invoiceType = invoiceType
            self.payer = payer
            self.payee = payee
            self.invoiceIdentifier = invoiceIdentifier
            self.issueDate = issueDate
            self.invoiceAmount = invoiceAmount
            self.creationDate = creationDate
            self.lastUpdatedDate = lastUpdatedDate
            self.billingPeriod = billingPeriod
            self.dueDate = dueDate
            self.paymentTerms = paymentTerms
            self.invoiceAmountBreakdowns = invoiceAmountBreakdowns
            self.invoiceSettlementBreakdowns = invoiceSettlementBreakdowns
            self.relatedIdentifiers = relatedIdentifiers
        }
    }
}

extension Amazon.`Selling Partner`.FinancesInvoices.InvoiceHeader.InvoiceStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IN_PROGRESS": .inProgress
            case "REJECTED": .rejected
            case "PARTIALLY_PAID": .partiallyPaid
            case "PARTIALLY_DEDUCTED": .partiallyDeducted
            case "PAID": .paid
            case "DEDUCTED": .deducted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "IN_PROGRESS"
        case .rejected: "REJECTED"
        case .partiallyPaid: "PARTIALLY_PAID"
        case .partiallyDeducted: "PARTIALLY_DEDUCTED"
        case .paid: "PAID"
        case .deducted: "DEDUCTED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FinancesInvoices.InvoiceHeader.InvoiceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AP_INVENTORY": .apInventory
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apInventory: "AP_INVENTORY"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FinancesInvoices.InvoiceHeader {
    public enum InvoiceStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case rejected
        case partiallyPaid
        case partiallyDeducted
        case paid
        case deducted
        case other(String)
    }
}

extension Amazon.`Selling Partner`.FinancesInvoices.InvoiceHeader {
    public enum InvoiceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apInventory
        case other
        case otherValue(String)
    }
}
