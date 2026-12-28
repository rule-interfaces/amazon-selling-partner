import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAdditionalSellerInputsResult: Hashable, Sendable, JSON.Coded {
        @Named("ShipmentLevelFields")
        public var shipmentLevelFields: [Amazon.SellingPartner.MerchantFulfillment.AdditionalInputs]?
        @Named("ItemLevelFieldsList")
        public var itemLevelFieldsList: [Amazon.SellingPartner.MerchantFulfillment.ItemLevelFields]?

        public init(shipmentLevelFields: [Amazon.SellingPartner.MerchantFulfillment.AdditionalInputs]? = nil, itemLevelFieldsList: [Amazon.SellingPartner.MerchantFulfillment.ItemLevelFields]? = nil) {
            self.shipmentLevelFields = shipmentLevelFields
            self.itemLevelFieldsList = itemLevelFieldsList
        }
    }
}
