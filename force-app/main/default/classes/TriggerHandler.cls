public virtual class TriggerHandler {
    private static Map<String, LoopCount> loopCountMap = new Map<String, LoopCount>();
    private static Set<String> bypassedHandlers = new Set<String>();

    @TestVisible
    private TriggerOperation context;
    @TestVisible
    private Boolean isTriggerExecuting;

    public TriggerHandler() {
        this.setTriggerContext();
    }

    public void run() {
        if (!validateRun()) {
            return;
        }

        addToLoopCount();                                           

        switch on this.context {
            when BEFORE_INSERT  { this.beforeInsert(); }
            when BEFORE_UPDATE  { this.beforeUpdate(); }
            when BEFORE_DELETE  { this.beforeDelete(); }
            when AFTER_INSERT   { this.afterInsert(); }
            when AFTER_UPDATE   { this.afterUpdate(); }
            when AFTER_DELETE   { this.afterDelete(); }
            when AFTER_UNDELETE { this.afterUndelete(); }
        }
    }

    public void setMaxLoopCount(Integer max) {
        String handlerName = getHandlerName();
        if (!loopCountMap.containsKey(handlerName)) {
            loopCountMap.put(handlerName, new LoopCount(max));
        } else {
            loopCountMap.get(handlerName).setMax(max);
        }
    }

    public static void bypass(String handlerName) {
        bypassedHandlers.add(handlerName);
    }

    public static void clearBypass(String handlerName) {
        bypassedHandlers.remove(handlerName);
    }

    public static Boolean isBypassed(String handlerName) {
        return bypassedHandlers.contains(handlerName);
    }

    public static void clearAllBypasses() {
        bypassedHandlers.clear();
    }

    @TestVisible
    private void setTriggerContext() {
        if (!Trigger.isExecuting && this.context == null) {
            this.isTriggerExecuting = false;
            return;
        }
        this.isTriggerExecuting = true;
        if (Trigger.operationType != null) {
            this.context = Trigger.operationType;
        }
    }

    private Boolean validateRun() {
        if (!this.isTriggerExecuting || this.context == null) {
            throw new TriggerHandlerException('Trigger handler chamado fora de um contexto de Trigger.');
        }
        return !bypassedHandlers.contains(getHandlerName());
    }

    private void addToLoopCount() {
        String handlerName = getHandlerName();
        if (loopCountMap.containsKey(handlerName)) {
            Boolean exceeded = loopCountMap.get(handlerName).increment();
            if (exceeded) {
                throw new TriggerHandlerException(
                    'Limite máximo de execuções (' + loopCountMap.get(handlerName).max + ') atingido para ' + handlerName
                );
            }
        }
    }

    private String getHandlerName() {
        return String.valueOf(this).substringBefore(':');
    }

    protected virtual void beforeInsert() {}
    protected virtual void beforeUpdate() {}
    protected virtual void beforeDelete() {}
    protected virtual void afterInsert() {}
    protected virtual void afterUpdate() {}
    protected virtual void afterDelete() {}
    protected virtual void afterUndelete() {}

    private class LoopCount {
        public Integer max;
        public Integer count = 0;

        public LoopCount(Integer max) {
            this.max = max;
        }

        public Boolean increment() {
            this.count++;
            return this.count > this.max;
        }

        public void setMax(Integer max) {
            this.max = max;
        }
    }

    public class TriggerHandlerException extends Exception {}
}
