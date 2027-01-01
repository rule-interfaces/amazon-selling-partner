import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardCompanyLogoModule: Hashable, Sendable, JSON.Coded {
        @Named("companyLogo")
        public var companyLogo: Amazon.`Selling Partner`.APlusContent.ImageComponent

        public init(companyLogo: Amazon.`Selling Partner`.APlusContent.ImageComponent) {
            self.companyLogo = companyLogo
        }
    }
}
