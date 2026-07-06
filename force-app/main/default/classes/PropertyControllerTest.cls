/**
 * This class contains unit tests for validating the behavior of Apex classes
 * and triggers.
 *
 * Unit tests are class methods that verify whether a particular piece
 * of code is working properly. Unit test methods take no arguments,
 * commit no data to the database, and are flagged with the testMethod
 * keyword in the method definition.
 *
 * All test methods in an org are executed whenever Apex code is deployed
 * to a production org to confirm correctness, ensure code
 * coverage, and prevent regressions. All Apex classes are
 * required to have at least 75% code coverage in order to be deployed
 * to a production org. In addition, all triggers must have some code coverage.
 * 
 * The @isTest class annotation indicates this class only contains test
 * methods. Classes defined with the @isTest annotation do not count against
 * the org size limit for all Apex scripts.
 *
 * See the Apex Language Reference for more information about Testing and Code Coverage.
 */
@isTest
public class PropertyControllerTest {

    @testSetup
    static void createTestData() {

        List<Property__c> properties = new List<Property__c>{

            new Property__c(
                Name = 'Property 1',
                Address__c = '123 Main Road',
                City__c = 'Coimbatore',
                State__c = 'Tamil Nadu',
                Country__c = 'India',
                Postal_Code__c = 641001,
                Description__c = '2 BHK Fully Furnished Apartment',
                Furnishing_Status__c = 'Furnished',
                Rent__c = 15000,
                Status__c = 'Available',
                Type__c = 'Residential'
            ),

            new Property__c(
                Name = 'Property 2',
                Address__c = '45 Anna Salai',
                City__c = 'Chennai',
                State__c = 'Tamil Nadu',
                Country__c = 'India',
                Postal_Code__c = 600001,
                Description__c = '3 BHK Semi Furnished Villa',
                Furnishing_Status__c = 'Semi-Furnished',
                Rent__c = 25000,
                Status__c = 'Occupied',
                Type__c = 'Residential'
            ),

            new Property__c(
                Name = 'Property 3',
                Address__c = '12 MG Road',
                City__c = 'Madurai',
                State__c = 'Tamil Nadu',
                Country__c = 'India',
                Postal_Code__c = 625001,
                Description__c = 'Commercial Office Space',
                Furnishing_Status__c = 'Unfurnished',
                Rent__c = 35000,
                Status__c = 'Available',
                Type__c = 'Commercial'
            )
        };

        insert properties;
    }

    @isTest
    static void testGetPropertiesWithoutFilters() {

        Test.startTest();

        List<Property__c> result = PropertyController.getProperties(
            1,
            10,
            null,
            null,
            null
        );

        Test.stopTest();

        System.assertEquals(3, result.size());
    }

    @isTest
    static void testGetPropertiesWithMaxPrice() {

        Test.startTest();

        List<Property__c> result = PropertyController.getProperties(
            1,
            10,
            20000,
            null,
            null
        );

        Test.stopTest();

        System.assertEquals(1, result.size());
        System.assertEquals('Property 1', result[0].Name);
    }

    @isTest
    static void testGetPropertiesWithStatus() {

        Test.startTest();

        List<Property__c> result = PropertyController.getProperties(
            1,
            10,
            null,
            'Available',
            null
        );

        Test.stopTest();

        System.assertEquals(2, result.size());
    }

    @isTest
    static void testGetPropertiesWithFurnishingStatus() {

        Test.startTest();

        List<Property__c> result = PropertyController.getProperties(
            1,
            10,
            null,
            null,
            'Furnished'
        );

        Test.stopTest();

        System.assertEquals(1, result.size());
        System.assertEquals('Property 1', result[0].Name);
    }

    @isTest
    static void testGetPropertiesWithAllFilters() {

        Test.startTest();

        List<Property__c> result = PropertyController.getProperties(
            1,
            10,
            20000,
            'Available',
            'Furnished'
        );

        Test.stopTest();

        System.assertEquals(1, result.size());
        System.assertEquals('Property 1', result[0].Name);
    }

    @isTest
    static void testGetPropertyCountWithoutFilters() {

        Test.startTest();

        Integer countResult = PropertyController.getPropertyCount(
            null,
            null,
            null
        );

        Test.stopTest();

        System.assertEquals(3, countResult);
    }

    @isTest
    static void testGetPropertyCountWithFilters() {

        Test.startTest();

        Integer countResult = PropertyController.getPropertyCount(
            20000,
            'Available',
            'Furnished'
        );

        Test.stopTest();

        System.assertEquals(1, countResult);
    }
}