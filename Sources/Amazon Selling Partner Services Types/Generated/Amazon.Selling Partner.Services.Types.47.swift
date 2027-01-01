public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Poa: Hashable, Sendable, JSON.Coded {
        @Named("appointmentTime")
        public var appointmentTime: Amazon.`Selling Partner`.Services.AppointmentTime?
        public var technicians: [Amazon.`Selling Partner`.Services.Technician]?
        @Named("uploadingTechnician")
        public var uploadingTechnician: String?
        @Named("uploadTime")
        public var uploadTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("poaType")
        public var poaType: Amazon.`Selling Partner`.Services.Poa.PoaType?

        public init(
            appointmentTime: Amazon.`Selling Partner`.Services.AppointmentTime? = nil,
            technicians: [Amazon.`Selling Partner`.Services.Technician]? = nil,
            uploadingTechnician: String? = nil,
            uploadTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            poaType: Amazon.`Selling Partner`.Services.Poa.PoaType? = nil
        ) {
            self.appointmentTime = appointmentTime
            self.technicians = technicians
            self.uploadingTechnician = uploadingTechnician
            self.uploadTime = uploadTime
            self.poaType = poaType
        }
    }
}

extension Amazon.`Selling Partner`.Services.Poa.PoaType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NO_SIGNATURE_DUMMY_POS": .noSignatureDummyPos
            case "CUSTOMER_SIGNATURE": .customerSignature
            case "DUMMY_RECEIPT": .dummyReceipt
            case "POA_RECEIPT": .poaReceipt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noSignatureDummyPos: "NO_SIGNATURE_DUMMY_POS"
        case .customerSignature: "CUSTOMER_SIGNATURE"
        case .dummyReceipt: "DUMMY_RECEIPT"
        case .poaReceipt: "POA_RECEIPT"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Services.Poa {
    public enum PoaType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noSignatureDummyPos
        case customerSignature
        case dummyReceipt
        case poaReceipt
        case other(String)
    }
}
