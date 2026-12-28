public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppointmentSlotReport: Hashable, Sendable, JSON.Coded {
        @Named("schedulingType")
        public var schedulingType: Amazon.SellingPartner.Services.AppointmentSlotReport.SchedulingType?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("appointmentSlots")
        public var appointmentSlots: [Amazon.SellingPartner.Services.AppointmentSlot]?

        public init(
            schedulingType: Amazon.SellingPartner.Services.AppointmentSlotReport.SchedulingType? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            appointmentSlots: [Amazon.SellingPartner.Services.AppointmentSlot]? = nil
        ) {
            self.schedulingType = schedulingType
            self.startTime = startTime
            self.endTime = endTime
            self.appointmentSlots = appointmentSlots
        }
    }
}

extension Amazon.SellingPartner.Services.AppointmentSlotReport.SchedulingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REAL_TIME_SCHEDULING": .realTimeScheduling
            case "NON_REAL_TIME_SCHEDULING": .nonRealTimeScheduling
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .realTimeScheduling: "REAL_TIME_SCHEDULING"
        case .nonRealTimeScheduling: "NON_REAL_TIME_SCHEDULING"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.Services.AppointmentSlotReport {
    public enum SchedulingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case realTimeScheduling
        case nonRealTimeScheduling
        case other(String)
    }
}
