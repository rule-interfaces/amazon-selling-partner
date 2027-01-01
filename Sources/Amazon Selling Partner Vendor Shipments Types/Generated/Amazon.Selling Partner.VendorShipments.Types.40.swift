public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stop: Hashable, Sendable, JSON.Coded {
        @Named("functionCode")
        public var functionCode: Amazon.`Selling Partner`.VendorShipments.Stop.FunctionCode
        @Named("locationIdentification")
        public var locationIdentification: Amazon.`Selling Partner`.VendorShipments.Location?
        @Named("arrivalTime")
        public var arrivalTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("departureTime")
        public var departureTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            functionCode: Amazon.`Selling Partner`.VendorShipments.Stop.FunctionCode,
            locationIdentification: Amazon.`Selling Partner`.VendorShipments.Location? = nil,
            arrivalTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            departureTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.functionCode = functionCode
            self.locationIdentification = locationIdentification
            self.arrivalTime = arrivalTime
            self.departureTime = departureTime
        }
    }
}

extension Amazon.`Selling Partner`.VendorShipments.Stop.FunctionCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PortOfDischarge": .portOfDischarge
            case "FreightPayableAt": .freightPayableAt
            case "PortOfLoading": .portOfLoading
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .portOfDischarge: "PortOfDischarge"
        case .freightPayableAt: "FreightPayableAt"
        case .portOfLoading: "PortOfLoading"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorShipments.Stop {
    public enum FunctionCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case portOfDischarge
        case freightPayableAt
        case portOfLoading
        case other(String)
    }
}
