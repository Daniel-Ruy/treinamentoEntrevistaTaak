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

}