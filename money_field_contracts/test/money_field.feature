Feature: Money field

  The acceptance contract for the money_field widget in isolation: entering an
  amount and pressing a button submits the parsed Money with the chosen action.

  Scenario: Submitting a deposit
    Given a money field
    When I enter 500 and tap deposit
    Then a deposit of 500 is submitted

  Scenario: Submitting a withdrawal
    Given a money field
    When I enter 120 and tap withdraw
    Then a withdrawal of 120 is submitted
