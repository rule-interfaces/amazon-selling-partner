import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var details: String?
        @Named("errorLevel")
        public var errorLevel: Amazon.SellingPartner.Services.Error.ErrorLevel?

        public init(code: String, message: String, details: String? = nil, errorLevel: Amazon.SellingPartner.Services.Error.ErrorLevel? = nil) {
            self.code = code
            self.message = message
            self.details = details
            self.errorLevel = errorLevel
        }
    }
}

extension Amazon.SellingPartner.Services.Error.ErrorLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ERROR": .error
            case "WARNING": .warning
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "ERROR"
        case .warning: "WARNING"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.Services.Error {
    public enum ErrorLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case warning
        case other(String)
    }
}
