public with sharing class LeaseReminderEmail {

    public class EmailRequest {
        @InvocableVariable(required=true)
        public String recipientEmail;

        @InvocableVariable(required=true)
        public String tenantName;
    }

    @InvocableMethod(label='Send Lease Reminder Email')
    public static void sendReminder(List<EmailRequest> requests) {

        List<Messaging.SingleEmailMessage> emails = buildEmails(requests);

        if (!emails.isEmpty() && !Test.isRunningTest()) {
            Messaging.sendEmail(emails);
        }
    }

    @TestVisible
    private static List<Messaging.SingleEmailMessage> buildEmails(List<EmailRequest> requests) {

        List<Messaging.SingleEmailMessage> emails = new List<Messaging.SingleEmailMessage>();

        for (EmailRequest req : requests) {

            if (String.isBlank(req.recipientEmail)) {
                continue;
            }

            Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
            mail.setToAddresses(new List<String>{req.recipientEmail});
            mail.setSubject('Lease Agreement Expiry Reminder');
            mail.setPlainTextBody(
                'Dear ' + req.tenantName +
                '\n\nThis is a friendly reminder that your lease agreement will expire in 30 days.' +
                '\n\nPlease contact the Property Management Team if you wish to renew your lease.' +
                '\n\nThank You,\nReal Estate Property Management Team'
            );

            emails.add(mail);
        }

        return emails;
    }
}