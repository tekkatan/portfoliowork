Feature: Payments
    In order to paying safely
    As a customer
    I want to use a creditcard

    Scenario: paying succesfully with a creditcard
        Given an active session with a valid creditcard
        When I click on 'Pay'
        Then the payment will be confirmed and a confirmation email is send
    
    Scenario: payment with an invalid creditcard
        Given an active session with an expired creditcard
        When I click on 'Pay'
        Then 402
        And the respons has:
        | veld  |waarde           |
        | status|error  |
        | msg   |card expired     |
