public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderPackage: Hashable, Sendable, JSON.Coded {
        @Named("packageReferenceId")
        public var packageReferenceId: String
        @Named("createdTime")
        public var createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("packageStatus")
        public var packageStatus: Amazon.`Selling Partner`.Orders.PackageStatus?
        public var carrier: String?
        @Named("shipTime")
        public var shipTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("shippingService")
        public var shippingService: String?
        @Named("trackingNumber")
        public var trackingNumber: String?
        @Named("shipFromAddress")
        public var shipFromAddress: Amazon.`Selling Partner`.Orders.MerchantAddress?
        @Named("packageItems")
        public var packageItems: [Amazon.`Selling Partner`.Orders.PackageItem]?

        public init(
            packageReferenceId: String,
            createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            packageStatus: Amazon.`Selling Partner`.Orders.PackageStatus? = nil,
            carrier: String? = nil,
            shipTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shippingService: String? = nil,
            trackingNumber: String? = nil,
            shipFromAddress: Amazon.`Selling Partner`.Orders.MerchantAddress? = nil,
            packageItems: [Amazon.`Selling Partner`.Orders.PackageItem]? = nil
        ) {
            self.packageReferenceId = packageReferenceId
            self.createdTime = createdTime
            self.packageStatus = packageStatus
            self.carrier = carrier
            self.shipTime = shipTime
            self.shippingService = shippingService
            self.trackingNumber = trackingNumber
            self.shipFromAddress = shipFromAddress
            self.packageItems = packageItems
        }
    }
}
