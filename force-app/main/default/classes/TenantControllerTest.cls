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
public class TenantControllerTest {

    @testSetup
    static void setupData() {

        List<Tenant__c> tenants = new List<Tenant__c>();

        tenants.add(new Tenant__c(
            Name = 'John Doe',
            Email__c = 'john@test.com',
            Phone__c = '9876543210'
        ));

        tenants.add(new Tenant__c(
            Name = 'Jane Smith',
            Email__c = 'jane@test.com',
            Phone__c = '9123456780'
        ));

        insert tenants;
    }

    @isTest
    static void testGetTenants() {

        Test.startTest();

        List<Tenant__c> result = TenantController.getTenants();

        Test.stopTest();

        System.assertNotEquals(null, result);
        System.assertEquals(2, result.size());
    }
}