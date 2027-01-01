import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewPackagingService: Hashable, Sendable, JSON.Coded {
        @Named("packagingOption")
        public var packagingOption: String?
        public var overbox: String?

        public init(packagingOption: String? = nil, overbox: String? = nil) {
            self.packagingOption = packagingOption
            self.overbox = overbox
        }
    }
}
