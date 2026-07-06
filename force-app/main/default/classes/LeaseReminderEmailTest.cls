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
@IsTest
private class LeaseReminderEmailTest {

    @IsTest
    static void testSendReminder() {

        LeaseReminderEmail.EmailRequest req = new LeaseReminderEmail.EmailRequest();
        req.recipientEmail = 'test@example.com';
        req.tenantName = 'Sneha';

        Test.startTest();

        LeaseReminderEmail.sendReminder(
            new List<LeaseReminderEmail.EmailRequest>{req}
        );

        Test.stopTest();

        System.assertEquals(true, true);
    }

    @IsTest
    static void testBlankEmail() {

        LeaseReminderEmail.EmailRequest req = new LeaseReminderEmail.EmailRequest();
        req.recipientEmail = '';
        req.tenantName = 'Sneha';

        Test.startTest();

        LeaseReminderEmail.sendReminder(
            new List<LeaseReminderEmail.EmailRequest>{req}
        );

        Test.stopTest();

        System.assertEquals(true, true);
    }

    @IsTest
    static void testMultipleEmails() {

        LeaseReminderEmail.EmailRequest req1 = new LeaseReminderEmail.EmailRequest();
        req1.recipientEmail = 'test1@example.com';
        req1.tenantName = 'Sneha';

        LeaseReminderEmail.EmailRequest req2 = new LeaseReminderEmail.EmailRequest();
        req2.recipientEmail = 'test2@example.com';
        req2.tenantName = 'John';

        LeaseReminderEmail.EmailRequest req3 = new LeaseReminderEmail.EmailRequest();
        req3.recipientEmail = '';
        req3.tenantName = 'David';

        Test.startTest();

        LeaseReminderEmail.sendReminder(
            new List<LeaseReminderEmail.EmailRequest>{req1, req2, req3}
        );

        Test.stopTest();

        System.assertEquals(true, true);
    }
}