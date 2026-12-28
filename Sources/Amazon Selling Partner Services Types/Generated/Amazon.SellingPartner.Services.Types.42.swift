import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceLocation: Hashable, Sendable, JSON.Coded {
        @Named("serviceLocationType")
        public var serviceLocationType: Amazon.SellingPartner.Services.ServiceLocation.ServiceLocationType?
        public var address: Amazon.SellingPartner.Services.Address?

        public init(serviceLocationType: Amazon.SellingPartner.Services.ServiceLocation.ServiceLocationType? = nil, address: Amazon.SellingPartner.Services.Address? = nil) {
            self.serviceLocationType = serviceLocationType
            self.address = address
        }
    }
}

extension Amazon.SellingPartner.Services.ServiceLocation.ServiceLocationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IN_HOME": .inHome
            case "IN_STORE": .inStore
            case "ONLINE": .online
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inHome: "IN_HOME"
        case .inStore: "IN_STORE"
        case .online: "ONLINE"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.Services.ServiceLocation {
    public enum ServiceLocationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inHome
        case inStore
        case online
        case other(String)
    }
}
