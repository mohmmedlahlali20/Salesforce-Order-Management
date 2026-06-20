trigger GigTaskTrigger on Gig_Task__c (before insert) {
    Set<Id> gigIds = new Set<Id>();
    for (Gig_Task__c task : Trigger.new) {
        if (task.Gig__c != null) {
            gigIds.add(task.Gig__c);
        }
    }
    
    Map<Id, Gig__c> parentGigs = new Map<Id, Gig__c>([
        SELECT Id, Status__c FROM Gig__c WHERE Id IN :gigIds
    ]);
    
    for (Gig_Task__c task : Trigger.new) {
        Gig__c parentGig = parentGigs.get(task.Gig__c);
        
        if (parentGig != null && parentGig.Status__c == 'Cancelled') {
            task.addError('Cannot add a task to a Cancelled Gig.');
        }
    }
}