import { LightningElement, api } from 'lwc';
import { updateRecord } from 'lightning/uiRecordApi';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import ORDER_ID_FIELD from '@salesforce/schema/Delivery_Order__c.Id';
import STATUS_FIELD from '@salesforce/schema/Delivery_Order__c.Order_Status__c';

export default class QuickCancelOrder extends LightningElement {
    @api recordId; // Automatic configuration injects the current Delivery Order ID line here

    handleCancel() {
        // Prepare structural fields mutation data map payload
        const fields = {};
        fields[ORDER_ID_FIELD.fieldApiName] = this.recordId;
        fields[STATUS_FIELD.fieldApiName] = 'Cancelled';

        const recordInput = { fields };

        // Execute engine transaction parameters directly via lightning UI API mapping
        updateRecord(recordInput)
            .then(() => {
                this.dispatchEvent(
                    new ShowToastEvent({
                        title: 'Success',
                        message: 'command was structural components perfectly!',
                        variant: 'success'
                    })
                );
            })
            .catch(error => {
                this.dispatchEvent(
                    new ShowToastEvent({
                        title: 'Error backend mechanism 🛑',
                        message: error.body.message,
                        variant: 'error'
                    })
                );
            });
    }
}