public import Amazon
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Reason: JSON.Coded, Hashable, Sendable {
        public var code: String?
        public var message: String?
        public var details: String?

        public init(code: String? = nil, message: String? = nil, details: String? = nil) {
            self.code = code
            self.message = message
            self.details = details
        }
    }
}
