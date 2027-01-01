import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAdditionalSellerInputsResult: Hashable, Sendable, JSON.Coded {
        @Named("ShipmentLevelFields")
        public var shipmentLevelFields: [Amazon.`Selling Partner`.MerchantFulfillment.AdditionalInputs]?
        @Named("ItemLevelFieldsList")
        public var itemLevelFieldsList: [Amazon.`Selling Partner`.MerchantFulfillment.ItemLevelFields]?

        public init(
            shipmentLevelFields: [Amazon.`Selling Partner`.MerchantFulfillment.AdditionalInputs]? = nil,
            itemLevelFieldsList: [Amazon.`Selling Partner`.MerchantFulfillment.ItemLevelFields]? = nil
        ) {
            self.shipmentLevelFields = shipmentLevelFields
            self.itemLevelFieldsList = itemLevelFieldsList
        }
    }
}
