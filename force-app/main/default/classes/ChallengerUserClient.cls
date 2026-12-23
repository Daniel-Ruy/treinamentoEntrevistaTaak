public with sharing class ChallengerUserClient {
    
    public static HttpResponse getUserDetail(String url ){
        if(String.isBlank(url)){
            return null;
        }
        else{
            String endpoint = url.trim();
            if(!endpoint.contains('https://jsonplaceholder.typicode.com/users/')){
                return null;
            }
        }
        HttpRequest req = new HttpRequest();
        req.setMethod('GET');
        req.setEndpoint(endpoint);
        Http http = new Http();
        
        TRY{
            HttpResponse res = http.send(req);
            if(res.getStatusCode() == 200){
                System.debug(res.getBody());
            }
        
            
        }CATCH (Exception e){

            System.debug('Error request : >>> ' + e.getMessage());


        }
           
        
    }
    
}