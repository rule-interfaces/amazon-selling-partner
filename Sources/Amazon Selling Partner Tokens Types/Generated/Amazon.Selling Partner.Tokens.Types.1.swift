import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Tokens {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestrictedResource: Hashable, Sendable, JSON.Coded {
        public var method: Amazon.`Selling Partner`.Tokens.RestrictedResource.Method
        public var path: String
        @Named("dataElements")
        public var dataElements: [String]?

        public init(method: Amazon.`Selling Partner`.Tokens.RestrictedResource.Method, path: String, dataElements: [String]? = nil) {
            self.method = method
            self.path = path
            self.dataElements = dataElements
        }
    }
}

extension Amazon.`Selling Partner`.Tokens.RestrictedResource.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "PUT": .put
            case "POST": .post
            case "DELETE": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .put: "PUT"
        case .post: "POST"
        case .delete: "DELETE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Tokens.RestrictedResource {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case put
        case post
        case delete
        case other(String)
    }
}
