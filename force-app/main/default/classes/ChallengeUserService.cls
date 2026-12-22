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
}