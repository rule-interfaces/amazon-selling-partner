public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellerDealPaymentEvent: Hashable, Sendable, JSON.Coded {
        @Named("postedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dealId")
        public var dealId: String?
        @Named("dealDescription")
        public var dealDescription: String?
        @Named("eventType")
        public var eventType: String?
        @Named("feeType")
        public var feeType: String?
        @Named("feeAmount")
        public var feeAmount: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("taxAmount")
        public var taxAmount: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("totalAmount")
        public var totalAmount: Amazon.`Selling Partner`.FinancesV0.Currency?

        public init(
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dealId: String? = nil,
            dealDescription: String? = nil,
            eventType: String? = nil,
            feeType: String? = nil,
            feeAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            taxAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            totalAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil
        ) {
            self.postedDate = postedDate
            self.dealId = dealId
            self.dealDescription = dealDescription
            self.eventType = eventType
            self.feeType = feeType
            self.feeAmount = feeAmount
            self.taxAmount = taxAmount
            self.totalAmount = totalAmount
        }
    }
}
