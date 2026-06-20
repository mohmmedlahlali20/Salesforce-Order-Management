trigger OrderLineItemTrigger on Order_Line_Item__c (before insert, before update) {
    Set<Id> cakeIds = new Set<Id>();
    
    for (Order_Line_Item__c item : Trigger.new) {
        if (item.Cake_Customer__c != null) {
            cakeIds.add(item.Cake_Customer__c);
        }
    }

    Map<Id, Cake__c> cakeMap = new Map<Id, Cake__c>([
        SELECT Id, Price__c FROM Cake__c WHERE Id IN :cakeIds
    ]);

    for (Order_Line_Item__c item : Trigger.new) {
        Cake__c associatedCake = cakeMap.get(item.Cake_Customer__c);
        
        if (associatedCake != null && item.Quantity__c != null) {
            Decimal unitPrice = associatedCake.Price__c != null ? associatedCake.Price__c : 0;
            item.Total_Price__c = item.Quantity__c * unitPrice;
        } else {
            item.Total_Price__c = 0;
        }
    }
}