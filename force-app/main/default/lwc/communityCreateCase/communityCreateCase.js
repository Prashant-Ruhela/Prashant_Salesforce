import { LightningElement } from 'lwc';
import createCase from '@salesforce/apex/CommunityCaseController.createCase';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class CommunityCreateCase extends LightningElement {

    subject;
    description;

    handleSubject(event) {
        this.subject = event.target.value;
    }

    handleDescription(event) {
        this.description = event.target.value;
    }

    handleSubmit() {
        createCase({
            subject: this.subject,
            description: this.description
        })
        .then(() => {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Success',
                    message: 'Case created successfully',
                    variant: 'success'
                })
            );
            this.subject = '';
            this.description = '';
        })
        .catch(error => {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error',
                    message: error.body.message,
                    variant: 'error'
                })
            );
        });
    }
}
