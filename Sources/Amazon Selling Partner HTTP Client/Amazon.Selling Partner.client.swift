#if HTTPClient
    public import Amazon_Login_HTTP_Client
    public import Amazon_Login_Selling_Partner_Failure
    public import Clock_Concurrency
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_9110
    public import OAuth

    extension Amazon.`Selling Partner` {
        public static func client<Store>(
            in region: Amazon.Login.Region,
            for stage: Stage = .production,
            by credential: OAuth.Credential<Store>,
            as agent: IETF.RFC.`9110`.Field.Value,
            over client: HTTP.Client,
            wall: Clock.Wall
        ) -> HTTP.Client {
            Amazon.Login.client(in: region, for: stage, by: credential, as: agent, over: client, wall: wall)
        }

        public static func client(
            in region: Amazon.Login.Region,
            for stage: Stage = .production,
            restricted token: OAuth.Hidden<String>,
            as agent: IETF.RFC.`9110`.Field.Value,
            over client: HTTP.Client,
            wall: Clock.Wall
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try Amazon.Login.client(in: region, for: stage, restricted: token, as: agent, over: client, wall: wall)
        }
    }
#endif
