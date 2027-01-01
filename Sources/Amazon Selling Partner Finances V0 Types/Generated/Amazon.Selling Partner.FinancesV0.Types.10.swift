public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayWithAmazonEvent: Hashable, Sendable, JSON.Coded {
        @Named("SellerOrderId")
        public var sellerOrderId: String?
        @Named("TransactionPostedDate")
        public var transactionPostedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("BusinessObjectType")
        public var businessObjectType: String?
        @Named("SalesChannel")
        public var salesChannel: String?
        @Named("Charge")
        public var charge: Amazon.`Selling Partner`.FinancesV0.ChargeComponent?
        @Named("FeeList")
        public var feeList: [Amazon.`Selling Partner`.FinancesV0.FeeComponent]?
        @Named("PaymentAmountType")
        public var paymentAmountType: String?
        @Named("AmountDescription")
        public var amountDescription: String?
        @Named("FulfillmentChannel")
        public var fulfillmentChannel: String?
        @Named("StoreName")
        public var storeName: String?

        public init(
            sellerOrderId: String? = nil,
            transactionPostedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            businessObjectType: String? = nil,
            salesChannel: String? = nil,
            charge: Amazon.`Selling Partner`.FinancesV0.ChargeComponent? = nil,
            feeList: [Amazon.`Selling Partner`.FinancesV0.FeeComponent]? = nil,
            paymentAmountType: String? = nil,
            amountDescription: String? = nil,
            fulfillmentChannel: String? = nil,
            storeName: String? = nil
        ) {
            self.sellerOrderId = sellerOrderId
            self.transactionPostedDate = transactionPostedDate
            self.businessObjectType = businessObjectType
            self.salesChannel = salesChannel
            self.charge = charge
            self.feeList = feeList
            self.paymentAmountType = paymentAmountType
            self.amountDescription = amountDescription
            self.fulfillmentChannel = fulfillmentChannel
            self.storeName = storeName
        }
    }
}
