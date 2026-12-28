#if HTTPClient
    public import Amazon_Selling_Partner

    extension Amazon.SellingPartner {
        @frozen public enum Stage: Hashable, Sendable, CaseIterable {
            case production
            case sandbox
        }
    }
#endif
