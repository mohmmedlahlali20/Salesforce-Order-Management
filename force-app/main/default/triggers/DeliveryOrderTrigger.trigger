trigger DeliveryOrderTrigger on Delivery_Order__c (before update) {
    for (Delivery_Order__c currentOrder : Trigger.new) {
        Delivery_Order__c oldOrder = Trigger.oldMap.get(currentOrder.Id);
        
        if (oldOrder.Order_Status__c == 'Cancelled') {
            currentOrder.addError(' This delivery order has already been Cancelled and locked.');
        }
    }
}