public with sharing class PropertyController {

    @AuraEnabled(cacheable=true)
    public static List<Property__c> getProperties(
        Integer pageNumber,
        Integer pageSize,
        Decimal maxPrice,
        String status,
        String furnishingStatus
    ) {

        Integer offsetValue = (pageNumber - 1) * pageSize;

        String query =
            'SELECT Id, Name, Address__c, City__c, State__c,' +
            ' Rent__c, Status__c, Furnishing_Status__c ' +
            'FROM Property__c WHERE Id != null ';

        if(maxPrice != null){
            query += 'AND Rent__c <= :maxPrice ';
        }

        if(String.isNotBlank(status)){
            query += 'AND Status__c = :status ';
        }

        if(String.isNotBlank(furnishingStatus)){
            query += 'AND Furnishing_Status__c = :furnishingStatus ';
        }

        query +=
            'ORDER BY CreatedDate DESC ' +
            'LIMIT :pageSize OFFSET :offsetValue';

        return Database.query(query);
    }

    @AuraEnabled(cacheable=true)
    public static Integer getPropertyCount(
        Decimal maxPrice,
        String status,
        String furnishingStatus
    ){

        String query =
            'SELECT COUNT() FROM Property__c WHERE Id != null ';

        if(maxPrice != null){
            query += 'AND Rent__c <= :maxPrice ';
        }

        if(String.isNotBlank(status)){
            query += 'AND Status__c = :status ';
        }

        if(String.isNotBlank(furnishingStatus)){
            query += 'AND Furnishing_Status__c = :furnishingStatus ';
        }

        return Database.countQuery(query);
    }
}