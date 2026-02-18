trigger OpportunityStageValidation on Opportunity (before update) {
    
    Map<String, Integer> stageOrder = new Map<String, Integer>{
        'Prospecting'    => 1,
        'Qualification'  => 2,
        'Needs Analysis' => 3,
        'Value Proposition' => 4,
        'Id. Decision Makers' => 5,
        'Perception Analysis' => 6,
        'Proposal/Price Quote' => 7,
        'Negotiation/Review' => 8,
        'Closed' => 9    
    };

    for (Opportunity opp : Trigger.new) {
        Opportunity oldOpp = Trigger.oldMap.get(opp.Id);
        if (oldOpp == null) continue; 

        String oldStage = oldOpp.StageName;
        String newStage = opp.StageName;

        
        if (oldStage == null || newStage == null) continue;
        if (!stageOrder.containsKey(oldStage) || !stageOrder.containsKey(newStage)) continue;

        Integer oldVal = stageOrder.get(oldStage);
        Integer newVal = stageOrder.get(newStage);

        
        if (newVal < oldVal) {
            opp.StageName.addError('⚠️ You cannot move the Stage backward.');
        }
    }
}