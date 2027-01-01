import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Appointment: Hashable, Sendable, JSON.Coded {
        @Named("appointmentId")
        public var appointmentId: String?
        @Named("appointmentStatus")
        public var appointmentStatus: Amazon.`Selling Partner`.Services.Appointment.AppointmentStatus?
        @Named("appointmentTime")
        public var appointmentTime: Amazon.`Selling Partner`.Services.AppointmentTime?
        @Named("assignedTechnicians")
        public var assignedTechnicians: [Amazon.`Selling Partner`.Services.Technician]?
        @Named("rescheduledAppointmentId")
        public var rescheduledAppointmentId: String?
        public var poa: Amazon.`Selling Partner`.Services.Poa?

        public init(
            appointmentId: String? = nil,
            appointmentStatus: Amazon.`Selling Partner`.Services.Appointment.AppointmentStatus? = nil,
            appointmentTime: Amazon.`Selling Partner`.Services.AppointmentTime? = nil,
            assignedTechnicians: [Amazon.`Selling Partner`.Services.Technician]? = nil,
            rescheduledAppointmentId: String? = nil,
            poa: Amazon.`Selling Partner`.Services.Poa? = nil
        ) {
            self.appointmentId = appointmentId
            self.appointmentStatus = appointmentStatus
            self.appointmentTime = appointmentTime
            self.assignedTechnicians = assignedTechnicians
            self.rescheduledAppointmentId = rescheduledAppointmentId
            self.poa = poa
        }
    }
}

extension Amazon.`Selling Partner`.Services.Appointment.AppointmentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "CANCELLED": .cancelled
            case "COMPLETED": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .cancelled: "CANCELLED"
        case .completed: "COMPLETED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Services.Appointment {
    public enum AppointmentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case cancelled
        case completed
        case other(String)
    }
}
