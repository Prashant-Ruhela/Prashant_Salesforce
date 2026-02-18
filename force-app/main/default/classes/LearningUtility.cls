public with sharing class LearningUtility {

    public static String getWelcomeMessage(String name) {
        if(String.isBlank(name)) {
            return 'Hello, Guest!';
        }
        return 'Hello, ' + name + '!';
    }

}
