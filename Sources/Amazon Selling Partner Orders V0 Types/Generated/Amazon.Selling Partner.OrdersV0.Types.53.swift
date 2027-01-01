import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidVerificationDetail: Hashable, Sendable, JSON.Coded {
        @Named("VerificationDetailType")
        public var verificationDetailType: String
        @Named("ValidVerificationStatuses")
        public var validVerificationStatuses: [Amazon.`Selling Partner`.OrdersV0.ValidVerificationDetail.ValidVerificationStatuses]

        public init(verificationDetailType: String, validVerificationStatuses: [Amazon.`Selling Partner`.OrdersV0.ValidVerificationDetail.ValidVerificationStatuses]) {
            self.verificationDetailType = verificationDetailType
            self.validVerificationStatuses = validVerificationStatuses
        }
    }
}

extension Amazon.`Selling Partner`.OrdersV0.ValidVerificationDetail.ValidVerificationStatuses {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Pending": .pending
            case "Approved": .approved
            case "Rejected": .rejected
            case "Expired": .expired
            case "Cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "Pending"
        case .approved: "Approved"
        case .rejected: "Rejected"
        case .expired: "Expired"
        case .cancelled: "Cancelled"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.OrdersV0.ValidVerificationDetail {
    public enum ValidVerificationStatuses: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case approved
        case rejected
        case expired
        case cancelled
        case other(String)
    }
}
