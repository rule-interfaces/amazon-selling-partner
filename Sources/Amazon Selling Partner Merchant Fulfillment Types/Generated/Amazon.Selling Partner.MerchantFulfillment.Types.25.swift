import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RejectedShippingService: Hashable, Sendable, JSON.Coded {
        @Named("CarrierName")
        public var carrierName: String
        @Named("ShippingServiceName")
        public var shippingServiceName: String
        @Named("ShippingServiceId")
        public var shippingServiceId: String
        @Named("RejectionReasonCode")
        public var rejectionReasonCode: String
        @Named("RejectionReasonMessage")
        public var rejectionReasonMessage: String?

        public init(carrierName: String, shippingServiceName: String, shippingServiceId: String, rejectionReasonCode: String, rejectionReasonMessage: String? = nil) {
            self.carrierName = carrierName
            self.shippingServiceName = shippingServiceName
            self.shippingServiceId = shippingServiceId
            self.rejectionReasonCode = rejectionReasonCode
            self.rejectionReasonMessage = rejectionReasonMessage
        }
    }
}
