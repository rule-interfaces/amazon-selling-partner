public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.FinanceRemittance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemittanceHeader: Hashable, Sendable, JSON.Coded {
        @Named("paymentDate")
        public var paymentDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("uniquePaymentId")
        public var uniquePaymentId: String
        @Named("paymentAmount")
        public var paymentAmount: Amazon.SellingPartner.FinanceRemittance.Currency
        @Named("remittanceStatus")
        public var remittanceStatus: Amazon.SellingPartner.FinanceRemittance.RemittanceHeader.RemittanceStatus
        @Named("paymentNumber")
        public var paymentNumber: String?
        @Named("exchangeRate")
        public var exchangeRate: JSON.Decimal?
        @Named("paymentAmountInInvoiceCurrency")
        public var paymentAmountInInvoiceCurrency: Amazon.SellingPartner.FinanceRemittance.Currency?
        @Named("paymentMethod")
        public var paymentMethod: String?
        @Named("lineItemCount")
        public var lineItemCount: Int32?
        @Named("relatedIdentifiers")
        public var relatedIdentifiers: [Amazon.SellingPartner.FinanceRemittance.RelatedIdentifier]?
        @Named("countryCode")
        public var countryCode: String?

        public init(
            paymentDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            uniquePaymentId: String,
            paymentAmount: Amazon.SellingPartner.FinanceRemittance.Currency,
            remittanceStatus: Amazon.SellingPartner.FinanceRemittance.RemittanceHeader.RemittanceStatus,
            paymentNumber: String? = nil,
            exchangeRate: JSON.Decimal? = nil,
            paymentAmountInInvoiceCurrency: Amazon.SellingPartner.FinanceRemittance.Currency? = nil,
            paymentMethod: String? = nil,
            lineItemCount: Int32? = nil,
            relatedIdentifiers: [Amazon.SellingPartner.FinanceRemittance.RelatedIdentifier]? = nil,
            countryCode: String? = nil
        ) {
            self.paymentDate = paymentDate
            self.uniquePaymentId = uniquePaymentId
            self.paymentAmount = paymentAmount
            self.remittanceStatus = remittanceStatus
            self.paymentNumber = paymentNumber
            self.exchangeRate = exchangeRate
            self.paymentAmountInInvoiceCurrency = paymentAmountInInvoiceCurrency
            self.paymentMethod = paymentMethod
            self.lineItemCount = lineItemCount
            self.relatedIdentifiers = relatedIdentifiers
            self.countryCode = countryCode
        }
    }
}

extension Amazon.SellingPartner.FinanceRemittance.RemittanceHeader.RemittanceStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IN_PROGRESS": .inProgress
            case "SUCCESSFUL": .successful
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "IN_PROGRESS"
        case .successful: "SUCCESSFUL"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.FinanceRemittance.RemittanceHeader {
    public enum RemittanceStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case successful
        case failed
        case other(String)
    }
}
