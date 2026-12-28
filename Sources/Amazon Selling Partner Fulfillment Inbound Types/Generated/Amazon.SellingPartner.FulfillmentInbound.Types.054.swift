import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboundOperationStatus: Hashable, Sendable, JSON.Coded {
        public var operation: String
        @Named("operationId")
        public var operationId: String
        @Named("operationProblems")
        public var operationProblems: [Amazon.SellingPartner.FulfillmentInbound.OperationProblem]
        @Named("operationStatus")
        public var operationStatus: Amazon.SellingPartner.FulfillmentInbound.InboundOperationStatus.OperationStatus

        public init(
            operation: String,
            operationId: String,
            operationProblems: [Amazon.SellingPartner.FulfillmentInbound.OperationProblem],
            operationStatus: Amazon.SellingPartner.FulfillmentInbound.InboundOperationStatus.OperationStatus
        ) {
            self.operation = operation
            self.operationId = operationId
            self.operationProblems = operationProblems
            self.operationStatus = operationStatus
        }
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.InboundOperationStatus.OperationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUCCESS": .success
            case "FAILED": .failed
            case "IN_PROGRESS": .inProgress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "SUCCESS"
        case .failed: "FAILED"
        case .inProgress: "IN_PROGRESS"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.InboundOperationStatus {
    public enum OperationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failed
        case inProgress
        case other(String)
    }
}
