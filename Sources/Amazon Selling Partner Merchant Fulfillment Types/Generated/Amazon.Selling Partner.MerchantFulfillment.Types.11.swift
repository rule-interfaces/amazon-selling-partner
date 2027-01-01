import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        @Named("OrderItemId")
        public var orderItemId: String
        @Named("Quantity")
        public var quantity: Int32
        @Named("ItemWeight")
        public var itemWeight: Amazon.`Selling Partner`.MerchantFulfillment.Weight?
        @Named("ItemDescription")
        public var itemDescription: String?
        @Named("TransparencyCodeList")
        public var transparencyCodeList: [String]?
        @Named("ItemLevelSellerInputsList")
        public var itemLevelSellerInputsList: [Amazon.`Selling Partner`.MerchantFulfillment.AdditionalSellerInputs]?
        @Named("LiquidVolume")
        public var liquidVolume: Amazon.`Selling Partner`.MerchantFulfillment.LiquidVolume?
        @Named("IsHazmat")
        public var isHazmat: Bool?
        @Named("DangerousGoodsDetails")
        public var dangerousGoodsDetails: Amazon.`Selling Partner`.MerchantFulfillment.DangerousGoodsDetails?

        public init(
            orderItemId: String,
            quantity: Int32,
            itemWeight: Amazon.`Selling Partner`.MerchantFulfillment.Weight? = nil,
            itemDescription: String? = nil,
            transparencyCodeList: [String]? = nil,
            itemLevelSellerInputsList: [Amazon.`Selling Partner`.MerchantFulfillment.AdditionalSellerInputs]? = nil,
            liquidVolume: Amazon.`Selling Partner`.MerchantFulfillment.LiquidVolume? = nil,
            isHazmat: Bool? = nil,
            dangerousGoodsDetails: Amazon.`Selling Partner`.MerchantFulfillment.DangerousGoodsDetails? = nil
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
