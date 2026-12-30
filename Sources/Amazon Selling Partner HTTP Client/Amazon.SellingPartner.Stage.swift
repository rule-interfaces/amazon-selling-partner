#if HTTPClient
    public import Amazon_Login_HTTP_Client
    public import Amazon_Login_Selling_Partner_Failure

    extension Amazon.SellingPartner {
        public typealias Stage = Amazon.Login.Stage
    }
#endif
