@isTest
private class DeliveryOrderTriggerTest {

    @isTest
    static void testBlockModificationOnCancelledOrder() {
        // 1. Prepare Data
        Delivery_Order__c testOrder = new Delivery_Order__c(
            Order_Status__c = 'Draft'
        );
        insert testOrder;

        // 2. Transition state to Cancelled
        testOrder.Order_Status__c = 'Cancelled';
        update testOrder;

        // 3. Try to change back to Draft
        testOrder.Order_Status__c = 'Draft';
        
        Test.startTest();
        try {
            update testOrder;
            System.assert(false, 'The trigger should have thrown an error.');
        } catch (DmlException e) {
            // Smooth string contains verification matrix checking parameters lines
            String errorMessage = e.getDmlMessage(0); 
            System.assert(errorMessage.contains('does not accepted this params'), 
                'Expected custom validation error message but got: ' + errorMessage);
        }
        Test.stopTest();
    }
}