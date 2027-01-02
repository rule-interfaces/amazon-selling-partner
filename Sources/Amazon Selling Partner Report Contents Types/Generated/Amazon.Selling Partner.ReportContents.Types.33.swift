public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellingPartnerRepeatPurchaseDataByAsin: Hashable, Sendable, JSON.Coded {
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var asin: String
        public var orders: Int64
        @Named("uniqueCustomers")
        public var uniqueCustomers: Int64
        @Named("repeatCustomersPctTotal")
        public var repeatCustomersPctTotal: JSON.Decimal
        @Named("repeatPurchaseRevenue")
        public var repeatPurchaseRevenue: Amazon.`Selling Partner`.ReportContents.SellingPartnerRepeatPurchaseDataByAsin.RepeatPurchaseRevenue
        @Named("repeatPurchaseRevenuePctTotal")
        public var repeatPurchaseRevenuePctTotal: JSON.Decimal

        public init(
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            asin: String,
            orders: Int64,
            uniqueCustomers: Int64,
            repeatCustomersPctTotal: JSON.Decimal,
            repeatPurchaseRevenue: Amazon.`Selling Partner`.ReportContents.SellingPartnerRepeatPurchaseDataByAsin.RepeatPurchaseRevenue,
            repeatPurchaseRevenuePctTotal: JSON.Decimal
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.asin = asin
            self.orders = orders
            self.uniqueCustomers = uniqueCustomers
            self.repeatCustomersPctTotal = repeatCustomersPctTotal
            self.repeatPurchaseRevenue = repeatPurchaseRevenue
            self.repeatPurchaseRevenuePctTotal = repeatPurchaseRevenuePctTotal
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.SellingPartnerRepeatPurchaseDataByAsin {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepeatPurchaseRevenue: Hashable, Sendable, JSON.Coded {
        public var amount: JSON.Decimal
        @Named("currencyCode")
        public var currencyCode: String

        public init(amount: JSON.Decimal, currencyCode: String) {
            self.amount = amount
            self.currencyCode = currencyCode
        }
    }
}
