public with sharing class CommunityCaseController {

    @AuraEnabled
    public static Id createCase(String subject, String description) {

        Case c = new Case();
        c.Subject = subject;
        c.Description = description;
        c.Origin = 'Community';

        // Agar community user contact se linked hai
        User u = [
            SELECT ContactId 
            FROM User 
            WHERE Id = :UserInfo.getUserId()
        ];
        if (u.ContactId != null) {
            c.ContactId = u.ContactId;
        }

        insert c;
        return c.Id;
    }
}