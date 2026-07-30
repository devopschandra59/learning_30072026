public with sharing class SampleCalculator {
    
    public class Result {
        @AuraEnabled public Integer sum;
        @AuraEnabled public Integer product;
        @AuraEnabled public Integer difference;
        @AuraEnabled public Decimal quotient;
    }

    @AuraEnabled(cacheable=true)
    public static Result calculate(Integer a, Integer b) {
        Result result = new Result();
        result.sum = a + b;
        result.product = a * b;
        result.difference = a - b;
        result.quotient = (b != 0) ? (Decimal.valueOf(a) / b) : null;
        return result;
    }

    public static String greet(String name) {
        if (String.isBlank(name)) {
            return 'Hello, Trailblazer!';
        }
        return 'Hello, ' + name + '!';
    }
}
 
