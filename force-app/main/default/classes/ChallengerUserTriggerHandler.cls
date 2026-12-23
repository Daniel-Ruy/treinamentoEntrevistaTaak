public with sharing class ChallengerUserTriggerHandler extends TriggerHandler {
    private List<ChallengerUser__c> newRecords;
    private List<ChallengerUser__c> oldRecords;
    private Map<Id, ChallengerUser__c> newMap;
    private Map<Id, ChallengerUser__c> oldMap;

    public ChallengerUserTriggerHandler() {
        this.newRecords = (List<ChallengerUser__c>) Trigger.new;
        this.oldRecords = (List<ChallengerUser__c>) Trigger.old;
        this.newMap     = (Map<Id, ChallengerUser__c>) Trigger.newMap;
        this.oldMap     = (Map<Id, ChallengerUser__c>) Trigger.oldMap;
    }

    protected override void beforeInsert() {



        if (this.newRecords == null || this.newRecords.isEmpty()){
            return;
        }
        for(challengerUser__c obj : newRecords){
            obj.url__c = ChallengeUserService.normalizedUrlsForTrigger(obj.url__c);
            if(!String.isBlank(obj.url__c)){
                ChallengerUserServiceTwo.updateDetailUser(this.newRecords);
            }
            else{
                return;
            }
        }

    }
    protected override void beforeUpdate() {
        if (this.newRecords == null || this.newRecords.isEmpty() || this.oldMap == null){
            return;
        }
        for (ChallengerUser__c obj : this.newRecords){
            ChallengerUser__c  oldObj = this.oldMap.get(obj.Id);
            if(obj.url__c != oldObj.url__c)
            obj.url__c =  ChallengeUserService.normalizedUrlsForTrigger(obj.url__c);
            ChallengerUserServiceTwo.updateDetailUser(this.newRecords);
            
        }


    }
    protected override void beforeDelete() {

    }
    protected override void afterInsert() {

    }
    protected override void afterUpdate() {

    }
    protected override void afterDelete() {

    }
    protected override void afterUndelete() {
        
    }
}
