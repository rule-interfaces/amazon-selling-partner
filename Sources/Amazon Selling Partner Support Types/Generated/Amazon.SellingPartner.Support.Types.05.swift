import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Support {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Appointment: Hashable, Sendable, JSON.Coded {
        @Named("appointmentId")
        public var appointmentId: String
        @Named("phoneNumber")
        public var phoneNumber: Amazon.SellingPartner.Support.PhoneNumber
        @Named("callbackTiming")
        public var callbackTiming: Amazon.SellingPartner.Support.CallbackTiming
        public var status: Amazon.SellingPartner.Support.Appointment.Status
        @Named("answeringParty")
        public var answeringParty: String?

        public init(
            appointmentId: String,
            phoneNumber: Amazon.SellingPartner.Support.PhoneNumber,
            callbackTiming: Amazon.SellingPartner.Support.CallbackTiming,
            status: Amazon.SellingPartner.Support.Appointment.Status,
            answeringParty: String? = nil
        ) {
            self.appointmentId = appointmentId
            self.phoneNumber = phoneNumber
            self.callbackTiming = callbackTiming
            self.status = status
            self.answeringParty = answeringParty
        }
    }
}

extension Amazon.SellingPartner.Support.Appointment.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SCHEDULED": .scheduled
            case "CANCELLED": .cancelled
            case "MISSED": .missed
            case "COMPLETED": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "SCHEDULED"
        case .cancelled: "CANCELLED"
        case .missed: "MISSED"
        case .completed: "COMPLETED"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.Support.Appointment {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case cancelled
        case missed
        case completed
        case other(String)
    }
}
