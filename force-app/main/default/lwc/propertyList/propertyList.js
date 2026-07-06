import { LightningElement, track } from 'lwc';

import getProperties from '@salesforce/apex/PropertyController.getProperties';
import getPropertyCount from '@salesforce/apex/PropertyController.getPropertyCount';

const columns = [
    { label: 'Property Name', fieldName: 'Name' },
    { label: 'City', fieldName: 'City__c' },
    { label: 'State', fieldName: 'State__c' },
    { label: 'Rent', fieldName: 'Rent__c', type: 'currency' },
    { label: 'Status', fieldName: 'Status__c' },
    { label: 'Furnishing', fieldName: 'Furnishing_Status__c' }
];

export default class PropertyList extends LightningElement {

    columns = columns;

    @track properties = [];

    pageNumber = 1;
    pageSize = 25;
    totalRecords = 0;

    maxPrice;
    status;
    furnishingStatus;

    connectedCallback() {
        this.loadData();
    }

    get statusOptions() {
        return [
            { label: 'All', value: '' },
            { label: 'Available', value: 'Available' },
            { label: 'Occupied', value: 'Occupied' }
        ];
    }

    get furnishingOptions() {
        return [
            { label: 'All', value: '' },
            { label: 'Furnished', value: 'Furnished' },
            { label: 'Semi-Furnished', value: 'Semi-Furnished' },
            { label: 'Unfurnished', value: 'Unfurnished' }
        ];
    }

    handlePrice(event){
        this.maxPrice = event.target.value;
    }

    handleStatus(event){
        this.status = event.detail.value;
    }

    handleFurnishing(event){
        this.furnishingStatus = event.detail.value;
    }

    search(){
        this.pageNumber = 1;
        this.loadData();
    }

    loadData(){

        getProperties({
            pageNumber: this.pageNumber,
            pageSize: this.pageSize,
            maxPrice: this.maxPrice,
            status: this.status,
            furnishingStatus: this.furnishingStatus
        })
        .then(result=>{
            this.properties = result;
        });

        getPropertyCount({
            maxPrice: this.maxPrice,
            status: this.status,
            furnishingStatus: this.furnishingStatus
        })
        .then(result=>{
            this.totalRecords = result;
        });

    }

    previous(){

        if(this.pageNumber>1){
            this.pageNumber--;
            this.loadData();
        }

    }

    next(){

        if(this.pageNumber < Math.ceil(this.totalRecords/this.pageSize)){
            this.pageNumber++;
            this.loadData();
        }

    }

    get disablePrevious(){
        return this.pageNumber===1;
    }

    get disableNext(){
        return this.pageNumber>=Math.ceil(this.totalRecords/this.pageSize);
    }

}