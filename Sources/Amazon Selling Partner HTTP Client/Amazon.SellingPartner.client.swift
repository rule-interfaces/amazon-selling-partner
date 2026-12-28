#if HTTPClient
    public import Amazon_Login
    public import Amazon_Selling_Partner
    import Amazon_Signature
    import Byte
    public import Clock_Concurrency
    public import HTTP
    public import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_6750
    public import IETF_RFC_9110
    public import OAuth
    import Time

    extension Amazon.SellingPartner {
        public static func client<Store>(
            in region: Amazon.Login.Region,
            for stage: Stage = .production,
            by credential: OAuth.Credential<Store>,
            as agent: IETF.RFC.`9110`.Field.Value,
            over client: HTTP.Client,
            wall: Clock.Wall
        ) -> HTTP.Client {
            let named = named(client, as: agent, wall: wall).origin(origin(in: region, for: stage))
            return HTTP.Client(
                send: { request throws(HTTP.Client.Error) in
                    try await named.send(authorized(request, by: await credential.kept()))
                },
                streaming: HTTP.Client.Streaming { request throws(HTTP.Client.Error) in
                    try await named.stream(authorized(request, by: await credential.kept()))
                }
            )
        }

        public static func client(
            in region: Amazon.Login.Region,
            for stage: Stage = .production,
            restricted token: OAuth.Hidden<String>,
            as agent: IETF.RFC.`9110`.Field.Value,
            over client: HTTP.Client,
            wall: Clock.Wall
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            named(client, as: agent, wall: wall)
                .header(IETF.RFC.`9110`.Field(name: access, value: try .init(token.value)))
                .origin(origin(in: region, for: stage))
        }
    }

    extension Amazon.SellingPartner {
        private static var access: IETF.RFC.`9110`.Field.Name { .init(unchecked: "x-amz-access-token") }

        private static var date: IETF.RFC.`9110`.Field.Name { .init(unchecked: "x-amz-date") }

        private static func named(_ client: HTTP.Client, as agent: IETF.RFC.`9110`.Field.Value, wall: Clock.Wall) -> HTTP.Client {
            client
                .header(IETF.RFC.`9110`.Field(name: .userAgent, value: agent))
                .prepared { request throws(HTTP.Client.Error) in
                    var request = request
                    request.headers.remove(date)
                    let moment = Amazon.Signature.Moment(epoch: .seconds(wall.now.seconds))
                    request.headers.append(IETF.RFC.`9110`.Field(name: date, value: .init(unchecked: moment.stamp)))
                    return request
                }
        }

        private static func authorized(
            _ request: IETF.RFC.`9110`.Message.Request<[Byte]>,
            by token: OAuth.Token?
        ) throws(HTTP.Client.Error) -> IETF.RFC.`9110`.Message.Request<[Byte]> {
            guard let token else { return request }
            var request = request
            request.headers.remove(access)
            do throws(IETF.RFC.`9110`.Field.Error) {
                request.headers.append(IETF.RFC.`9110`.Field(name: access, value: try .init(token.access.value.token)))
            } catch {
                throw .malformed
            }
            return request
        }
    }
#endif
