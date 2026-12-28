public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboundOrder: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("orderId")
        public var orderId: String
        @Named("orderStatus")
        public var orderStatus: Amazon.SellingPartner.WarehousingAndDistribution.InboundOrder.OrderStatus
        @Named("originAddress")
        public var originAddress: Amazon.SellingPartner.WarehousingAndDistribution.Address
        @Named("packagesToInbound")
        public var packagesToInbound: [Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackageQuantity]
        @Named("destinationDetails")
        public var destinationDetails: Amazon.SellingPartner.WarehousingAndDistribution.DestinationDetails?
        @Named("externalReferenceId")
        public var externalReferenceId: String?
        public var preferences: Amazon.SellingPartner.WarehousingAndDistribution.InboundPreferences?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            orderId: String,
            orderStatus: Amazon.SellingPartner.WarehousingAndDistribution.InboundOrder.OrderStatus,
            originAddress: Amazon.SellingPartner.WarehousingAndDistribution.Address,
            packagesToInbound: [Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackageQuantity],
            destinationDetails: Amazon.SellingPartner.WarehousingAndDistribution.DestinationDetails? = nil,
            externalReferenceId: String? = nil,
            preferences: Amazon.SellingPartner.WarehousingAndDistribution.InboundPreferences? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdAt = createdAt
            self.orderId = orderId
            self.orderStatus = orderStatus
            self.originAddress = originAddress
            self.packagesToInbound = packagesToInbound
            self.destinationDetails = destinationDetails
            self.externalReferenceId = externalReferenceId
            self.preferences = preferences
            self.updatedAt = updatedAt
        }
    }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.InboundOrder.OrderStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DRAFT": .draft
            case "VALIDATING": .validating
            case "CONFIRMED": .confirmed
            case "CLOSED": .closed
            case "EXPIRED": .expired
            case "CANCELLED": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "DRAFT"
        case .validating: "VALIDATING"
        case .confirmed: "CONFIRMED"
        case .closed: "CLOSED"
        case .expired: "EXPIRED"
        case .cancelled: "CANCELLED"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.InboundOrder {
    public enum OrderStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case validating
        case confirmed
        case closed
        case expired
        case cancelled
        case other(String)
    }
}
