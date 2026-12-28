#if HTTPClient
    public import Amazon_Login
    public import Amazon_Selling_Partner
    public import IETF_RFC_3986

    extension Amazon.SellingPartner {
        public static func origin(in region: Amazon.Login.Region, for stage: Stage = .production) -> IETF.RFC.`3986`.URI {
            switch (region, stage) {
            case (.america, .production): .init(unchecked: "https://sellingpartnerapi-na.amazon.com")
            case (.america, .sandbox): .init(unchecked: "https://sandbox.sellingpartnerapi-na.amazon.com")
            case (.europe, .production): .init(unchecked: "https://sellingpartnerapi-eu.amazon.com")
            case (.europe, .sandbox): .init(unchecked: "https://sandbox.sellingpartnerapi-eu.amazon.com")
            case (.east, .production): .init(unchecked: "https://sellingpartnerapi-fe.amazon.com")
            case (.east, .sandbox): .init(unchecked: "https://sandbox.sellingpartnerapi-fe.amazon.com")
            }
        }
    }
#endif
