import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentShipmentItem: Hashable, Sendable, JSON.Coded {
        @Named("sellerSku")
        public var sellerSku: String
        @Named("sellerFulfillmentOrderItemId")
        public var sellerFulfillmentOrderItemId: String
        public var quantity: Int32
        @Named("packageNumber")
        public var packageNumber: Int32?
        @Named("serialNumber")
        public var serialNumber: String?
        @Named("manufacturerLotCodes")
        public var manufacturerLotCodes: [String]?

        public init(sellerSku: String, sellerFulfillmentOrderItemId: String, quantity: Int32, packageNumber: Int32? = nil, serialNumber: String? = nil, manufacturerLotCodes: [String]? = nil) {
            self.sellerSku = sellerSku
            self.sellerFulfillmentOrderItemId = sellerFulfillmentOrderItemId
            self.quantity = quantity
            self.packageNumber = packageNumber
            self.serialNumber = serialNumber
            self.manufacturerLotCodes = manufacturerLotCodes
        }
    }
}
