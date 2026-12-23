public with sharing class ChallengeUserIntegration {
    
    
    public static String getUser(Integer userId){
        if(userId == null || userId <= 0){

            return null;
            
        }
        String endpoint = 'https://jsonplaceholder.typicode.com/users/'+String.valueOf(userId);

        HttpRequest req = new HttpRequest();
        req.setEndpoint(endpoint);
        req.setMethod('GET');
        req.setTimeout(10000);
        req.setHeader('Accept', 'application/json');

        Http http = new Http();
        HttpResponse response = http.send(req);
        if(response.getStatusCode() == 200){
            return response.getBody();
        }else{
            return null;
        }
    }

    public static ChallengeUserWrapper getUserDetails(Integer userId){

        String jsonBody = getUser(userId);
        if(jsonBody == null || String.isBlank(jsonBody)){
            return null;
        }
        return ChallengeUserWrapper.parse(jsonBody);
    }

}

