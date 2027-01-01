#if HTTPClient
    public import Amazon_Login_HTTP_Client
    public import Amazon_Login_Selling_Partner_Failure
    public import IETF_RFC_3986

    extension Amazon.`Selling Partner` {
        public static func origin(in region: Amazon.Login.Region, for stage: Stage = .production) -> IETF.RFC.`3986`.URI {
            Amazon.Login.origin(in: region, for: stage)
        }
    }
#endif
