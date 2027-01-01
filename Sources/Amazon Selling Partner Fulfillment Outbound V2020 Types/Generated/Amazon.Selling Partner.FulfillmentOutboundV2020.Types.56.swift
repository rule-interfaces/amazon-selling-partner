import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasonCodeDetails: Hashable, Sendable, JSON.Coded {
        @Named("returnReasonCode")
        public var returnReasonCode: String
        public var description: String
        @Named("translatedDescription")
        public var translatedDescription: String?

        public init(returnReasonCode: String, description: String, translatedDescription: String? = nil) {
            self.returnReasonCode = returnReasonCode
            self.description = description
            self.translatedDescription = translatedDescription
        }
    }
}
