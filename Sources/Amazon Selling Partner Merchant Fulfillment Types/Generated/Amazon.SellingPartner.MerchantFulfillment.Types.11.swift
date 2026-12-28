import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        @Named("OrderItemId")
        public var orderItemId: String
        @Named("Quantity")
        public var quantity: Int32
        @Named("ItemWeight")
        public var itemWeight: Amazon.SellingPartner.MerchantFulfillment.Weight?
        @Named("ItemDescription")
        public var itemDescription: String?
        @Named("TransparencyCodeList")
        public var transparencyCodeList: [String]?
        @Named("ItemLevelSellerInputsList")
        public var itemLevelSellerInputsList: [Amazon.SellingPartner.MerchantFulfillment.AdditionalSellerInputs]?
        @Named("LiquidVolume")
        public var liquidVolume: Amazon.SellingPartner.MerchantFulfillment.LiquidVolume?
        @Named("IsHazmat")
        public var isHazmat: Bool?
        @Named("DangerousGoodsDetails")
        public var dangerousGoodsDetails: Amazon.SellingPartner.MerchantFulfillment.DangerousGoodsDetails?

        public init(
            orderItemId: String,
            quantity: Int32,
            itemWeight: Amazon.SellingPartner.MerchantFulfillment.Weight? = nil,
            itemDescription: String? = nil,
            transparencyCodeList: [String]? = nil,
            itemLevelSellerInputsList: [Amazon.SellingPartner.MerchantFulfillment.AdditionalSellerInputs]? = nil,
            liquidVolume: Amazon.SellingPartner.MerchantFulfillment.LiquidVolume? = nil,
            isHazmat: Bool? = nil,
            dangerousGoodsDetails: Amazon.SellingPartner.MerchantFulfillment.DangerousGoodsDetails? = nil
        ) {
            self.orderItemId = orderItemId
            self.quantity = quantity
            self.itemWeight = itemWeight
            self.itemDescription = itemDescription
            self.transparencyCodeList = transparencyCodeList
            self.itemLevelSellerInputsList = itemLevelSellerInputsList
            self.liquidVolume = liquidVolume
            self.isHazmat = isHazmat
            self.dangerousGoodsDetails = dangerousGoodsDetails
        }
    }
}
