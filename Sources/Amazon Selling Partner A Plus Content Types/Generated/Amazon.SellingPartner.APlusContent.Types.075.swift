import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParagraphComponent: Hashable, Sendable, JSON.Coded {
        @Named("textList")
        public var textList: [Amazon.SellingPartner.APlusContent.TextComponent]

        public init(textList: [Amazon.SellingPartner.APlusContent.TextComponent]) {
            self.textList = textList
        }
    }
}
