public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentRequestDetails: Hashable, Sendable, JSON.Coded {
        @Named("AmazonOrderId")
        public var amazonOrderId: String
        @Named("ItemList")
        public var itemList: [Amazon.`Selling Partner`.MerchantFulfillment.Item]
        @Named("ShipFromAddress")
        public var shipFromAddress: Amazon.`Selling Partner`.MerchantFulfillment.Address
        @Named("PackageDimensions")
        public var packageDimensions: Amazon.`Selling Partner`.MerchantFulfillment.PackageDimensions
        @Named("Weight")
        public var weight: Amazon.`Selling Partner`.MerchantFulfillment.Weight
        @Named("ShippingServiceOptions")
        public var shippingServiceOptions: Amazon.`Selling Partner`.MerchantFulfillment.ShippingServiceOptions
        @Named("SellerOrderId")
        public var sellerOrderId: String?
        @Named("MustArriveByDate")
        public var mustArriveByDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("ShipDate")
        public var shipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("LabelCustomization")
        public var labelCustomization: Amazon.`Selling Partner`.MerchantFulfillment.LabelCustomization?

        public init(
            amazonOrderId: String,
            itemList: [Amazon.`Selling Partner`.MerchantFulfillment.Item],
            shipFromAddress: Amazon.`Selling Partner`.MerchantFulfillment.Address,
            packageDimensions: Amazon.`Selling Partner`.MerchantFulfillment.PackageDimensions,
            weight: Amazon.`Selling Partner`.MerchantFulfillment.Weight,
            shippingServiceOptions: Amazon.`Selling Partner`.MerchantFulfillment.ShippingServiceOptions,
            sellerOrderId: String? = nil,
            mustArriveByDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            labelCustomization: Amazon.`Selling Partner`.MerchantFulfillment.LabelCustomization? = nil
        ) {
            self.amazonOrderId = amazonOrderId
            self.itemList = itemList
            self.shipFromAddress = shipFromAddress
            self.packageDimensions = packageDimensions
            self.weight = weight
            self.shippingServiceOptions = shippingServiceOptions
            self.sellerOrderId = sellerOrderId
            self.mustArriveByDate = mustArriveByDate
            self.shipDate = shipDate
            self.labelCustomization = labelCustomization
        }
    }
}
