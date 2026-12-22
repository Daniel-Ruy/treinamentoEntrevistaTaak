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

    }
    protected override void beforeUpdate() {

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
