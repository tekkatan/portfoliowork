Feature: ${FEATURE}
    In order to ${PURPOSE}
    As a ${ROLE}
    I want to ${WANT}

    Scenario: ${SCENARIO_TITLE}
        Given ${GIVEN}
        When ${WHEN}
        Then ${THEN}
    
    Scenario: ${SCENARIO_TITLE_2}
        Given ${GIVEN_2}
        When ${WHEN_2}
        Then ${STATUS_CODE}
        And the respons has:
        | veld  |waarde           |
        | status|${STATUS_VALUE}  |
        | msg   |${MSG_VALUE}     |