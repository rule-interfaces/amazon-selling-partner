import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextComponent: Hashable, Sendable, JSON.Coded {
        public var value: String
        @Named("decoratorSet")
        public var decoratorSet: [Amazon.`Selling Partner`.APlusContent.Decorator]?

        public init(value: String, decoratorSet: [Amazon.`Selling Partner`.APlusContent.Decorator]? = nil) {
            self.value = value
            self.decoratorSet = decoratorSet
        }
    }
}
