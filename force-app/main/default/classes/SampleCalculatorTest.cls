@isTest
private class SampleCalculatorTest {
    @isTest static void testCalculate() {
        SampleCalculator.Result result = SampleCalculator.calculate(10, 2);
        System.assertEquals(12, result.sum);
        System.assertEquals(20, result.product);
        System.assertEquals(8, result.difference);
        System.assertEquals(5.0, result.quotient);
    }

    @isTest static void testCalculateDivideByZero() {
        SampleCalculator.Result result = SampleCalculator.calculate(10, 0);
        System.assertEquals(10, result.sum);
        System.assertEquals(0, result.product);
        System.assertEquals(10, result.difference);
        System.assertEquals(null, result.quotient);
    }

    @isTest static void testGreet() {
        System.assertEquals('Hello, Trailblazer!', SampleCalculator.greet(''));
        System.assertEquals('Hello, Handra!', SampleCalculator.greet('Handra'));
    }
}
