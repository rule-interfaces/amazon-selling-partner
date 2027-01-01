public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAdsPaymentEvent: Hashable, Sendable, JSON.Coded {
        @Named("postedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("transactionType")
        public var transactionType: String?
        @Named("invoiceId")
        public var invoiceId: String?
        @Named("baseValue")
        public var baseValue: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("taxValue")
        public var taxValue: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("transactionValue")
        public var transactionValue: Amazon.`Selling Partner`.FinancesV0.Currency?

        public init(
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            transactionType: String? = nil,
            invoiceId: String? = nil,
            baseValue: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            taxValue: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            transactionValue: Amazon.`Selling Partner`.FinancesV0.Currency? = nil
        ) {
            self.postedDate = postedDate
            self.transactionType = transactionType
            self.invoiceId = invoiceId
            self.baseValue = baseValue
            self.taxValue = taxValue
            self.transactionValue = transactionValue
        }
    }
}
