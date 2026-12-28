public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentRequestDetails: Hashable, Sendable, JSON.Coded {
        @Named("AmazonOrderId")
        public var amazonOrderId: String
        @Named("ItemList")
        public var itemList: [Amazon.SellingPartner.MerchantFulfillment.Item]
        @Named("ShipFromAddress")
        public var shipFromAddress: Amazon.SellingPartner.MerchantFulfillment.Address
        @Named("PackageDimensions")
        public var packageDimensions: Amazon.SellingPartner.MerchantFulfillment.PackageDimensions
        @Named("Weight")
        public var weight: Amazon.SellingPartner.MerchantFulfillment.Weight
        @Named("ShippingServiceOptions")
        public var shippingServiceOptions: Amazon.SellingPartner.MerchantFulfillment.ShippingServiceOptions
        @Named("SellerOrderId")
        public var sellerOrderId: String?
        @Named("MustArriveByDate")
        public var mustArriveByDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("ShipDate")
        public var shipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("LabelCustomization")
        public var labelCustomization: Amazon.SellingPartner.MerchantFulfillment.LabelCustomization?

        public init(
            amazonOrderId: String,
            itemList: [Amazon.SellingPartner.MerchantFulfillment.Item],
            shipFromAddress: Amazon.SellingPartner.MerchantFulfillment.Address,
            packageDimensions: Amazon.SellingPartner.MerchantFulfillment.PackageDimensions,
            weight: Amazon.SellingPartner.MerchantFulfillment.Weight,
            shippingServiceOptions: Amazon.SellingPartner.MerchantFulfillment.ShippingServiceOptions,
            sellerOrderId: String? = nil,
            mustArriveByDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            labelCustomization: Amazon.SellingPartner.MerchantFulfillment.LabelCustomization? = nil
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
