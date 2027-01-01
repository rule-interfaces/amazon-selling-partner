public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrochargeEvent: Hashable, Sendable, JSON.Coded {
        @Named("RetrochargeEventType")
        public var retrochargeEventType: String?
        @Named("AmazonOrderId")
        public var amazonOrderId: String?
        @Named("PostedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("BaseTax")
        public var baseTax: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("ShippingTax")
        public var shippingTax: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("MarketplaceName")
        public var marketplaceName: String?
        @Named("RetrochargeTaxWithheldList")
        public var retrochargeTaxWithheldList: [Amazon.`Selling Partner`.FinancesV0.TaxWithheldComponent]?

        public init(
            retrochargeEventType: String? = nil,
            amazonOrderId: String? = nil,
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            baseTax: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            shippingTax: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            marketplaceName: String? = nil,
            retrochargeTaxWithheldList: [Amazon.`Selling Partner`.FinancesV0.TaxWithheldComponent]? = nil
        ) {
            self.retrochargeEventType = retrochargeEventType
            self.amazonOrderId = amazonOrderId
            self.postedDate = postedDate
            self.baseTax = baseTax
            self.shippingTax = shippingTax
            self.marketplaceName = marketplaceName
            self.retrochargeTaxWithheldList = retrochargeTaxWithheldList
        }
    }
}
