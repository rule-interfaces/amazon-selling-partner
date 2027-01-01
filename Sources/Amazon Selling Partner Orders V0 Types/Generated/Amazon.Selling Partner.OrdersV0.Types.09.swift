public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackageDetail: Hashable, Sendable, JSON.Coded {
        @Named("packageReferenceId")
        public var packageReferenceId: String
        @Named("carrierCode")
        public var carrierCode: String
        @Named("trackingNumber")
        public var trackingNumber: String
        @Named("shipDate")
        public var shipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("orderItems")
        public var orderItems: [Amazon.`Selling Partner`.OrdersV0.ConfirmShipmentOrderItem]
        @Named("carrierName")
        public var carrierName: String?
        @Named("shippingMethod")
        public var shippingMethod: String?
        @Named("shipFromSupplySourceId")
        public var shipFromSupplySourceId: String?

        public init(
            packageReferenceId: String,
            carrierCode: String,
            trackingNumber: String,
            shipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            orderItems: [Amazon.`Selling Partner`.OrdersV0.ConfirmShipmentOrderItem],
            carrierName: String? = nil,
            shippingMethod: String? = nil,
            shipFromSupplySourceId: String? = nil
        ) {
            self.packageReferenceId = packageReferenceId
            self.carrierCode = carrierCode
            self.trackingNumber = trackingNumber
            self.shipDate = shipDate
            self.orderItems = orderItems
            self.carrierName = carrierName
            self.shippingMethod = shippingMethod
            self.shipFromSupplySourceId = shipFromSupplySourceId
        }
    }
}
