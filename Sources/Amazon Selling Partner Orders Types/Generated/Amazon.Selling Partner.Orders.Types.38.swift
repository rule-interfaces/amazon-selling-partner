import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackageStatus: Hashable, Sendable, JSON.Coded {
        public var status: Amazon.`Selling Partner`.Orders.PackageStatus.Status
        @Named("detailedStatus")
        public var detailedStatus: String?

        public init(status: Amazon.`Selling Partner`.Orders.PackageStatus.Status, detailedStatus: String? = nil) {
            self.status = status
            self.detailedStatus = detailedStatus
        }
    }
}

extension Amazon.`Selling Partner`.Orders.PackageStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "IN_TRANSIT": .inTransit
            case "SHIPPED": .shipped
            case "DELIVERED": .delivered
            case "CANCELLED": .cancelled
            case "UNDELIVERABLE": .undeliverable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .inTransit: "IN_TRANSIT"
        case .shipped: "SHIPPED"
        case .delivered: "DELIVERED"
        case .cancelled: "CANCELLED"
        case .undeliverable: "UNDELIVERABLE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Orders.PackageStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inTransit
        case shipped
        case delivered
        case cancelled
        case undeliverable
        case other(String)
    }
}
