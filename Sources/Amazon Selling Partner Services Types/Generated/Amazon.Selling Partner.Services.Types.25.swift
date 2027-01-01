public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceJob: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("serviceJobId")
        public var serviceJobId: String?
        @Named("serviceJobStatus")
        public var serviceJobStatus: Amazon.`Selling Partner`.Services.ServiceJob.ServiceJobStatus?
        @Named("scopeOfWork")
        public var scopeOfWork: Amazon.`Selling Partner`.Services.ScopeOfWork?
        public var seller: Amazon.`Selling Partner`.Services.Seller?
        @Named("serviceJobProvider")
        public var serviceJobProvider: Amazon.`Selling Partner`.Services.ServiceJobProvider?
        @Named("preferredAppointmentTimes")
        public var preferredAppointmentTimes: [Amazon.`Selling Partner`.Services.AppointmentTime]?
        public var appointments: [Amazon.`Selling Partner`.Services.Appointment]?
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
        public var buyer: Amazon.`Selling Partner`.Services.Buyer?
        @Named("associatedItems")
        public var associatedItems: [Amazon.`Selling Partner`.Services.AssociatedItem]?
        @Named("serviceLocation")
        public var serviceLocation: Amazon.`Selling Partner`.Services.ServiceLocation?
        public var payments: [Amazon.`Selling Partner`.Services.Payment]?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            serviceJobId: String? = nil,
            serviceJobStatus: Amazon.`Selling Partner`.Services.ServiceJob.ServiceJobStatus? = nil,
            scopeOfWork: Amazon.`Selling Partner`.Services.ScopeOfWork? = nil,
            seller: Amazon.`Selling Partner`.Services.Seller? = nil,
            serviceJobProvider: Amazon.`Selling Partner`.Services.ServiceJobProvider? = nil,
            preferredAppointmentTimes: [Amazon.`Selling Partner`.Services.AppointmentTime]? = nil,
            appointments: [Amazon.`Selling Partner`.Services.Appointment]? = nil,
            serviceOrderId: String? = nil,
            productOrderIds: [String]? = nil,
            trackingIds: [String]? = nil,
            marketplaceId: String? = nil,
            storeId: String? = nil,
            buyer: Amazon.`Selling Partner`.Services.Buyer? = nil,
            associatedItems: [Amazon.`Selling Partner`.Services.AssociatedItem]? = nil,
            serviceLocation: Amazon.`Selling Partner`.Services.ServiceLocation? = nil,
            payments: [Amazon.`Selling Partner`.Services.Payment]? = nil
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

extension Amazon.`Selling Partner`.Services.ServiceJob.ServiceJobStatus {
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

extension Amazon.`Selling Partner`.Services.ServiceJob {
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
