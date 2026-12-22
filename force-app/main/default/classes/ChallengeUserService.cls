public with sharing class ChallengeUserService {
    
    public static Boolean validateUrl(String url) {
        return !String.isBlank(url);
    }
    
    public static List<String> getValidUrls(Set<Id> recordsId) {
        
        if (recordsId == null || recordsId.isEmpty()) {
            return new List<String>();
        }
        
        Set<String> uniqueUrls = new Set<String>();
        
        List<ChallengerUser__c> records = [
            SELECT Id, url__c
            FROM ChallengerUser__c
            WHERE Id IN :recordsId
            WITH USER_MODE
        ];
        
        for (ChallengerUser__c record : records) {
            if (validateUrl(record.url__c)) {
                uniqueUrls.add(record.url__c);
            }
        }
        
        return new List<String>(uniqueUrls);
    }
    
    public static void normalizedUrls(Map<Id, String> urlsById) {
        if (urlsById == null || urlsById.isEmpty()) {
            return;
        }
        
        List<ChallengerUser__c> records = [
        SELECT Id, url__c 
        FROM ChallengerUser__c 
        WHERE Id IN :urlsById.keySet() 
        WITH USER_MODE
    ];
        
        List<ChallengerUser__c> recordsToUpdate = new List<ChallengerUser__c>();
        
        for (ChallengerUser__c record : records) {
            String url = urlsById.get(record.Id);
            
            if (String.isNotBlank(url)) {
                url = url.trim();
                
                if (!url.startsWithIgnoreCase('https://') && !url.startsWithIgnoreCase('http://')) {
                    url = 'https://' + url;
                }
                
                record.url__c = url;
                recordsToUpdate.add(record);
            }
        }
        
        if (!recordsToUpdate.isEmpty()) {
            update as user recordsToUpdate;
        }
    }
    
}