import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParagraphComponent: Hashable, Sendable, JSON.Coded {
        @Named("textList")
        public var textList: [Amazon.`Selling Partner`.APlusContent.TextComponent]

        public init(textList: [Amazon.`Selling Partner`.APlusContent.TextComponent]) {
            self.textList = textList
        }
    }
}
