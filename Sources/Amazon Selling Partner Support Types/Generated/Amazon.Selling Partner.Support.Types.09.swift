import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Support {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneNumber: Hashable, Sendable, JSON.Coded {
        @Named("countryCode")
        public var countryCode: String
        public var number: String
        public var `extension`: String?

        public init(countryCode: String, number: String, extension: String? = nil) {
            self.countryCode = countryCode
            self.number = number
            self.`extension` = `extension`
        }
    }
}
