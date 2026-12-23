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
    
    public static Map<String, List<Id>> getDuplicateUrls (Set<Id> ids){
        
        if( ids == null ||  ids.isEmpty()  ){
            return new Map<String, List<Id>>();
        }
        Map<String, List<Id>> mapDuplicateurls = new Map<String, List<Id>>();
        List<ChallengerUser__c> queryRecords = [SELECT id, url__c FROM ChallengerUser__c WHERE Id in : ids WITH USER_MODE];
        
        
        for(ChallengerUser__c record : queryRecords){
            
            if (String.isNotBlank(record.url__c)){
                String key = record.url__c.trim();
                
                if(!mapDuplicateurls.containsKey(key)){
                    mapDuplicateurls.put(key, new List<Id>{record.Id});
                    
                }else{
                    mapDuplicateurls.get(key).add(record.Id);
                }
                
            }
        }
        Map<String, list<Id>> duplicateUrls = new Map<String, List<id>>();
        for(String key : mapDuplicateurls.keySet()){
            if (mapDuplicateurls.get(key).size() > 1 ){
                duplicateUrls.get(key, mapDuplicateurls.get(key));
            }
            
        }
        return duplicateUrls;
    }
    
    public static String normalizedUrlsForTrigger(String url){
        
        String urlUpdated = url;
        
        if (!String.isBlank(url)){
            urlUpdated = url.trim();
            if (!urlUpdated.startsWithIgnoreCase('https://') && !urlUpdated.startsWithIgnoreCase('http://')) {
                urlUpdated = 'https://' + urlUpdated;
                
            }
            
        }
        
        return urlUpdated;
        
    }
    
    public static void updateSpecificUrl (Set<Id> recordIds, Id targetId){
        
        List<ChallengerUser__c> lstRecords = [SELECT Id, url__c FROM ChallengerUser__c WHERE id IN : recordIds WITH USER_MODE];
        
        Map<Id, ChallengerUser__c> mapChallengerUser = new Map<id, ChallengerUser__c>();
        mapChallengerUser.putAll(lstRecords);
        
        if (mapChallengerUser.containsKey(targetId)){
            
            ChallengerUser__c targetRecord = mapChallengerUser.get(targetId);
            targetRecord.url__c = 'https://salesforce.com';
            update as user targetRecord;
        }
        
    }
}