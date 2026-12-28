import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reservation: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.SellingPartner.Services.Reservation.TypeValue
        public var availability: Amazon.SellingPartner.Services.AvailabilityRecord
        @Named("reservationId")
        public var reservationId: String?

        public init(type: Amazon.SellingPartner.Services.Reservation.TypeValue, availability: Amazon.SellingPartner.Services.AvailabilityRecord, reservationId: String? = nil) {
            self.type = type
            self.availability = availability
            self.reservationId = reservationId
        }
    }
}

extension Amazon.SellingPartner.Services.Reservation.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPOINTMENT": .appointment
            case "TRAVEL": .travel
            case "VACATION": .vacation
            case "BREAK": .`break`
            case "TRAINING": .training
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appointment: "APPOINTMENT"
        case .travel: "TRAVEL"
        case .vacation: "VACATION"
        case .`break`: "BREAK"
        case .training: "TRAINING"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.Services.Reservation {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appointment
        case travel
        case vacation
        case `break`
        case training
        case other(String)
    }
}
