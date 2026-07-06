import { LightningElement, wire } from 'lwc';
import getTenants from '@salesforce/apex/TenantController.getTenants';

const COLUMNS = [
    {
        label: 'Tenant Name',
        fieldName: 'Name',
        type: 'text'
    },
    {
        label: 'Phone Number',
        fieldName: 'Phone__c',
        type: 'phone'
    },
    {
        label: 'Email',
        fieldName: 'Email__c',
        type: 'email'
    }
];

export default class TenantList extends LightningElement {

    columns = COLUMNS;
    tenants = [];
    error;

    @wire(getTenants)
    wiredTenants({ error, data }) {
        if (data) {
            this.tenants = data;
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.tenants = [];
        }
    }
}