public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceJob: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("serviceJobId")
        public var serviceJobId: String?
        @Named("serviceJobStatus")
        public var serviceJobStatus: Amazon.SellingPartner.Services.ServiceJob.ServiceJobStatus?
        @Named("scopeOfWork")
        public var scopeOfWork: Amazon.SellingPartner.Services.ScopeOfWork?
        public var seller: Amazon.SellingPartner.Services.Seller?
        @Named("serviceJobProvider")
        public var serviceJobProvider: Amazon.SellingPartner.Services.ServiceJobProvider?
        @Named("preferredAppointmentTimes")
        public var preferredAppointmentTimes: [Amazon.SellingPartner.Services.AppointmentTime]?
        public var appointments: [Amazon.SellingPartner.Services.Appointment]?
        @Named("serviceOrderId")
        public var serviceOrderId: String?
        @Named("productOrderIds")
        public var productOrderIds: [String]?
        @Named("trackingIds")
        public var trackingIds: [String]?
        @Named("marketplaceId")
        public var marketplaceId: String?
        @Named("storeId")
        public var storeId: String?
        public var buyer: Amazon.SellingPartner.Services.Buyer?
        @Named("associatedItems")
        public var associatedItems: [Amazon.SellingPartner.Services.AssociatedItem]?
        @Named("serviceLocation")
        public var serviceLocation: Amazon.SellingPartner.Services.ServiceLocation?
        public var payments: [Amazon.SellingPartner.Services.Payment]?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            serviceJobId: String? = nil,
            serviceJobStatus: Amazon.SellingPartner.Services.ServiceJob.ServiceJobStatus? = nil,
            scopeOfWork: Amazon.SellingPartner.Services.ScopeOfWork? = nil,
            seller: Amazon.SellingPartner.Services.Seller? = nil,
            serviceJobProvider: Amazon.SellingPartner.Services.ServiceJobProvider? = nil,
            preferredAppointmentTimes: [Amazon.SellingPartner.Services.AppointmentTime]? = nil,
            appointments: [Amazon.SellingPartner.Services.Appointment]? = nil,
            serviceOrderId: String? = nil,
            productOrderIds: [String]? = nil,
            trackingIds: [String]? = nil,
            marketplaceId: String? = nil,
            storeId: String? = nil,
            buyer: Amazon.SellingPartner.Services.Buyer? = nil,
            associatedItems: [Amazon.SellingPartner.Services.AssociatedItem]? = nil,
            serviceLocation: Amazon.SellingPartner.Services.ServiceLocation? = nil,
            payments: [Amazon.SellingPartner.Services.Payment]? = nil
        ) {
            self.createTime = createTime
            self.serviceJobId = serviceJobId
            self.serviceJobStatus = serviceJobStatus
            self.scopeOfWork = scopeOfWork
            self.seller = seller
            self.serviceJobProvider = serviceJobProvider
            self.preferredAppointmentTimes = preferredAppointmentTimes
            self.appointments = appointments
            self.serviceOrderId = serviceOrderId
            self.productOrderIds = productOrderIds
            self.trackingIds = trackingIds
            self.marketplaceId = marketplaceId
            self.storeId = storeId
            self.buyer = buyer
            self.associatedItems = associatedItems
            self.serviceLocation = serviceLocation
            self.payments = payments
        }
    }
}

extension Amazon.SellingPartner.Services.ServiceJob.ServiceJobStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOT_SERVICED": .notServiced
            case "CANCELLED": .cancelled
            case "COMPLETED": .completed
            case "PENDING_SCHEDULE": .pendingSchedule
            case "NOT_FULFILLABLE": .notFulfillable
            case "HOLD": .hold
            case "PAYMENT_DECLINED": .paymentDeclined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notServiced: "NOT_SERVICED"
        case .cancelled: "CANCELLED"
        case .completed: "COMPLETED"
        case .pendingSchedule: "PENDING_SCHEDULE"
        case .notFulfillable: "NOT_FULFILLABLE"
        case .hold: "HOLD"
        case .paymentDeclined: "PAYMENT_DECLINED"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.Services.ServiceJob {
    public enum ServiceJobStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notServiced
        case cancelled
        case completed
        case pendingSchedule
        case notFulfillable
        case hold
        case paymentDeclined
        case other(String)
    }
}
