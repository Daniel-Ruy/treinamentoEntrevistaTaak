public with sharing class ChallengerUserServiceTwo {
    
    public static void updateDetailUser(List<id> recordId){
        List<ChallengerUser__c> qryChallengerUser = [SELECT 
                                                    Id, url__c,ExternalId__c, Username__c, Email__c,City__c,Company__c
                                                    FROM ChallengerUser__c
                                                    WHERE  Id  =:recordId LIMIT 1];
        
        WrapperClass wrapper = (WrapperClass) WrapperClass.parse(ChallengerUserClient.getUserDetail(qryChallengerUser[0].url__c));
        
        for(ChallengerUser__c actualRecord : qryChallengerUser ){
            actualRecord.Name = wrapper.name;
            actualRecord.ExternalId__c = wrapper.id;
            actualRecord.Username__c = wrapper.username;
            actualRecord.Email__c = wrapper.email;
            actualRecord.City__c = wrapper.address.city;
            actualRecord.Company__c = wrapper.company.name;
            
        }
        
    }
    
}