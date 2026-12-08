@validation
Feature: Financial and family validation

  @structured_finances
  Scenario: Structured finances calculate totals and recalculate after income edits
    Given I start the interview at "Application_for_name_change.yml"
    And the maximum seconds for each step is 90
    When I get to "download Application_for_name_change" with this data:
      | var | value | trigger |
      | acknowledged_information_use | True | |
      | signature_timing | print | |
      | all_applicants_resident_six_months | True | |
      | request_fee_waiver | True | |
      | users[0].release_other_names | Robin Former | |
      | users[0].release_sex | Female | |
      | users[0].release_race | White | |
      | users[0].name.first | Robin | |
      | users[0].name.last | Original | |
      | users[0].birthdate | 01/02/1970 | |
      | users[0].address.address | 123 Example Street | |
      | users[0].address.city | St. Paul | |
      | users[0].address.state | MN | |
      | users[0].address.zip | 55101 | |
      | users[0].address.county | Ramsey | |
      | users[0].phone_number | 6125550100 | |
      | users[0].email | robin@example.com | |
      | interpreter_request | False | |
      | district_court_county | Ramsey | |
      | request_for_applicant_name_change | True | |
      | users1_name_first_change | Robin | |
      | users1_name_last_change | Newname | |
      | request_for_applicant_name_change_on_birth_record | False | |
      | request_sex_change_on_birth_record | False | |
      | replacement_birth_record | False | |
      | not_married | True | |
      | no_minor_children | True | |
      | parties_have_criminal_history | False | |
      | applicant_spouse_or_children_have_claim_interest_or_lien_in_Minnesota | parties_do_not_have_claim_interest_or_lien | |
      | users1_involved_in_victim_or_witness_protection | False | |
      | users1_inmate_in_correctional_facility_and_submitting_inmate_aff | False | |
      | users1_divorced_seeking_change_to_legal_name_on_birth_certificate | False | |
      | fee_legal_services | False | |
      | fee_public_assistance | none | |
      | fee_household_people.there_are_any | True | |
      | fee_household_people[0].full_name | Jamie Partner | |
      | fee_household_people[0].age | 28 | |
      | fee_household_people[0].relationship | partner | |
      | fee_household_people[0].monthly_take_home | 500 | |
      | fee_household_people[0].income_source | Part-time job | |
      | fee_household_people.there_is_another | False | |
      | fee_income_types["job"] | True | |
      | fee_income_sources | Job | |
      | fee_monthly_income | 3000 | |
      | fee_income_is_average | False | |
      | fee_yearly_income | 42000 | |
      | fee_manual_below_guideline | False | |
      | fee_debt | 1000 | |
      | fee_cash | 5 | |
      | fee_accounts | 10 | |
      | fee_other_reasons | Medical emergency | |
      | fee_property.there_are_any | True | |
      | fee_property[0].kind | vehicle | |
      | fee_property[0].description | 2015 Example Car | |
      | fee_property[0].estimated_value | 5000 | |
      | fee_property[0].amount_owed | 2000 | |
      | fee_property[1].kind | personal | |
      | fee_property[1].description | Savings bonds | |
      | fee_property[1].estimated_value | 200 | |
      | fee_property[1].amount_owed | 0 | |
      | fee_expense_housing | 1000 | |
      | fee_expense_utilities | 150 | |
      | fee_expense_food | 300 | |
      | fee_expense_car_payments | 100 | |
      | fee_expense_car_insurance | 75 | |
      | fee_expense_child_support | 0 | |
      | fee_expense_spousal_support | 0 | |
      | fee_expense_childcare | 0 | |
      | fee_expense_medical | 50 | |
      | fee_expense_phone | 40 | |
      | fee_expense_other | 25 | |
      | fee_expense_other_description | Internet | |
      | fee_property.target_number | 2 | |
      | spouse_other_relief | False | |
      | parent_service_method | personal_service | |
      | parent_notice_exception_court_confirmed | True | |
    Then I download "fee_waiver_affidavit.pdf"
    And the fee PDF should use the six official court pages
    And the downloaded PDF "fee_waiver_affidavit.pdf" field "household_1_name" should equal "Jamie Partner"
    And the downloaded PDF "fee_waiver_affidavit.pdf" field "household_1_age" should equal "28"
    And the downloaded PDF "fee_waiver_affidavit.pdf" field "household_1_relationship" should equal "partner"
    And the official fee PDF expenses should total "1740.00"
    And the official fee PDF equity should total "3200.00"
    And the downloaded PDF "fee_waiver_affidavit.pdf" should contain "42000.00"
    When I follow the review link containing "Edit packet information"
    And I follow the review link containing "Housing and living expenses"
    And I get to "review packet choices" with this data:
      | var | value | trigger |
      | fee_expense_housing | 1100 | |
    When I tap to continue
    And I discard the previous download "fee_waiver_affidavit.pdf"
    And I download "fee_waiver_affidavit.pdf"
    And the fee PDF should use the six official court pages
    Then the official fee PDF expenses should total "1840.00"
    And the downloaded PDF "fee_waiver_affidavit.pdf" field "expense_housing" should equal "1100.00"
    When I follow the review link containing "Edit packet information"
    And I follow the review link containing "Property and equity"
    And I edit the table row containing "2015 Example Car"
    And I get to "review packet choices" with this data:
      | var | value | trigger |
      | fee_property[0].amount_owed | 4000 | |
    When I tap to continue
    And I discard the previous download "fee_waiver_affidavit.pdf"
    And I download "fee_waiver_affidavit.pdf"
    And the fee PDF should use the six official court pages
    Then the official fee PDF equity should total "1200.00"
    When I follow the review link containing "Edit packet information"
    And I follow the review link containing "Yearly household income"
    And I get to "review packet choices" with this data:
      | var | value | trigger |
      | fee_yearly_income | 20000 | |
      | fee_manual_below_guideline | True | |
    When I tap to continue
    Then the question id should be "review yearly income difference"
    And I should see the phrase "Your yearly amount is lower"
    When I tap to continue
    Then the question id should be "download Application_for_name_change"
    When I discard the previous download "fee_waiver_affidavit.pdf"
    And I download "fee_waiver_affidavit.pdf"
    And the fee PDF should use the six official court pages
    And the downloaded PDF "fee_waiver_affidavit.pdf" should contain "20000.00"
    And the downloaded PDF "fee_waiver_affidavit.pdf" field "expense_housing" should equal ""
    And the downloaded PDF "fee_waiver_affidavit.pdf" should not contain "2015 Example Car"
    When I follow the review link containing "Edit packet information"
    And I follow the review link containing "Household members"
    Then the question id should be "review fee household"
    When I edit the table row containing "Jamie Partner"
    And I set the variable "fee_household_people[0].relationship" to "spouse"
    Then I cannot continue
    And I should see the phrase "You told us you are not married"
    When I get to "download Application_for_name_change" with this data:
      | var | value | trigger |
      | fee_household_people[0].full_name | Morgan Partner | |
      | fee_household_people[0].relationship | partner | |
      | fee_household_people[0].monthly_take_home | 750 | |
      | fee_household_people[0].income_source | Updated job | |
    When I discard the previous download "fee_waiver_affidavit.pdf"
    And I download "fee_waiver_affidavit.pdf"
    And the fee PDF should use the six official court pages
    Then the downloaded PDF "fee_waiver_affidavit.pdf" field "household_1_name" should equal "Morgan Partner"
    And the downloaded PDF "fee_waiver_affidavit.pdf" field "household_1_age" should equal "28"
    And the downloaded PDF "fee_waiver_affidavit.pdf" field "household_1_relationship" should equal "partner"
    And the downloaded PDF "fee_waiver_affidavit.pdf" field "other_income_1_amount" should equal "750.00"
    And the downloaded PDF "fee_waiver_affidavit.pdf" should not contain "Jamie Partner"
    When I follow the review link containing "Edit packet information"
    And I follow the review link containing "Household members"
    And I delete the table row containing "Morgan Partner"
    And I get to "download Application_for_name_change" with this data:
      | var | value | trigger |
      | fee_household_people.there_are_any | False | |
      | fee_manual_below_guideline | False | |
    When I discard the previous download "fee_waiver_affidavit.pdf"
    And I download "fee_waiver_affidavit.pdf"
    And the fee PDF should use the six official court pages
    Then the downloaded PDF "fee_waiver_affidavit.pdf" field "household_size" should equal "1"
    And the downloaded PDF "fee_waiver_affidavit.pdf" should not contain "Morgan Partner"
    And the official fee PDF expenses should total "1840.00"
    And the official fee PDF equity should total "1200.00"


  @child_partial_name
  Scenario: A partial requested child name must be completed
    Given I start the interview at "Application_for_name_change.yml"
    And the maximum seconds for each step is 90
    When I get to "child requested name" with this data:
      | var | value | trigger |
      | acknowledged_information_use | True | |
      | signature_timing | print | |
      | all_applicants_resident_six_months | True | |
      | request_fee_waiver | False | |
      | users[0].release_other_names | Robin Former | |
      | users[0].release_sex | Female | |
      | users[0].release_race | White | |
      | spouses[0].release_other_names | Jamie Former | |
      | spouses[0].release_sex | Male | |
      | spouses[0].release_race | White | |
      | children[0].release_other_names | | |
      | children[0].release_sex | Female | |
      | children[0].release_race | White | |
      | children[1].release_other_names | | |
      | children[1].release_sex | Male | |
      | children[1].release_race | White | |
      | children[2].release_other_names | | |
      | children[2].release_sex | Female | |
      | children[2].release_race | White | |
      | parent_address_known | True | |
      | court_administrator_address | 15 West Kellogg Boulevard | |
      | court_administrator_city_state_zip | St. Paul, MN 55102 | |
      | felony_notices[0].person | users[0] | |
      | felony_notices[0].kind | minnesota | |
      | felony_notices[0].authority | Ramsey County, Minnesota | |
      | users[0].name.first | Robin | |
      | users[0].name.last | Original | |
      | users[0].birthdate | 01/02/1970 | |
      | users[0].address.address | 123 Example Street | |
      | users[0].address.city | St. Paul | |
      | users[0].address.state | MN | |
      | users[0].address.zip | 55101 | |
      | users[0].address.county | Ramsey | |
      | users[0].phone_number | 6125550100 | |
      | users[0].email | robin@example.com | |
      | interpreter_request | False | |
      | district_court_county | Ramsey | |
      | request_for_applicant_name_change | True | |
      | users1_name_first_change | Robin | |
      | users1_name_last_change | Newname | |
      | request_for_applicant_name_change_on_birth_record | False | |
      | request_sex_change_on_birth_record | False | |
      | replacement_birth_record | False | |
      | not_married | True | |
      | no_minor_children | False | |
      | parties_have_criminal_history | False | |
      | applicant_spouse_or_children_have_claim_interest_or_lien_in_Minnesota | parties_do_not_have_claim_interest_or_lien | |
      | users1_involved_in_victim_or_witness_protection | False | |
      | users1_inmate_in_correctional_facility_and_submitting_inmate_aff | False | |
      | users1_divorced_seeking_change_to_legal_name_on_birth_certificate | False | |
      | children.target_number | 3 | |
      | minor_children_listed_not_included_in_application | minor_children_included_yes | |
      | request_childrens_name_change | True | |
      | children[0].name.first | First | |
      | children[0].name.last | Child | |
      | children[0].birthdate | 01/02/2013 | |
      | children[1].name.first | Second | |
      | children[1].name.last | SurnameTwo | |
      | children[1].birthdate | 01/02/2014 | |
      | children[2].name.first | Third | |
      | children[2].name.last | SurnameThree | |
      | children[2].birthdate | 01/02/2015 | |
      | children[0].requested_first | First | |
      | children[0].requested_last | Newname | |
      | children[1].requested_first | Second | |
      | children[1].requested_last | Newname | |
      | children[2].requested_first | Third | |
      | children[2].requested_last | Newname | |
      | children[0].name_change_parent_role | legal_parent | |
      | children[0].name_change_parent_basis | birth_certificate | |
      | children[0].name_change_authority_uncertain | False | |
      | children[0].name_change_resident_six_months | True | |
      | children[0].name_change_same_home | True | |
      | children[0].name_change_relief | name_only | |
      | children[0].name_change_other_parent_status | none_unknown | |
      | children[0].name_change_shared_parent_confirmed | True | |
      | children[0].name_change_no_parent_on_certificate | True | |
      | children[0].name_change_no_marriage_presumption | True | |
      | children[0].name_change_no_recognition | True | |
      | children[0].name_change_no_parentage_order | True | |
      | children[1].name_change_parent_role | legal_parent | |
      | children[1].name_change_parent_basis | birth_certificate | |
      | children[1].name_change_authority_uncertain | False | |
      | children[1].name_change_resident_six_months | True | |
      | children[1].name_change_same_home | True | |
      | children[1].name_change_relief | name_only | |
      | children[1].name_change_other_parent_status | none_unknown | |
      | children[1].name_change_shared_parent_confirmed | True | |
      | children[1].name_change_no_parent_on_certificate | True | |
      | children[1].name_change_no_marriage_presumption | True | |
      | children[1].name_change_no_recognition | True | |
      | children[1].name_change_no_parentage_order | True | |
      | children[2].name_change_parent_role | legal_parent | |
      | children[2].name_change_parent_basis | birth_certificate | |
      | children[2].name_change_authority_uncertain | False | |
      | children[2].name_change_resident_six_months | True | |
      | children[2].name_change_same_home | True | |
      | children[2].name_change_relief | name_only | |
      | children[2].name_change_other_parent_status | none_unknown | |
      | children[2].name_change_shared_parent_confirmed | True | |
      | children[2].name_change_no_parent_on_certificate | True | |
      | children[2].name_change_no_marriage_presumption | True | |
      | children[2].name_change_no_recognition | True | |
      | children[2].name_change_no_parentage_order | True | |
      | spouse_other_relief | False | |
      | parent_service_method | personal_service | |
      | parent_notice_exception_court_confirmed | True | |
    When I set the variable "children[0].requested_first" to "Avery"
    Then I cannot continue
    And I should see the phrase "Enter both a first and last name"
    When I set the variable "children[0].requested_last" to "Newname"
    And I tap to continue
    Then the question id should be "child requested name"
    And I should see the phrase "Second"

  @adult_child_guard
  Scenario: An adult in the minor-child list gets an editable referral
    Given I start the interview at "Application_for_name_change.yml"
    And the maximum seconds for each step is 90
    When I get to "child age help" with this data:
      | var | value | trigger |
      | acknowledged_information_use | True | |
      | signature_timing | print | |
      | all_applicants_resident_six_months | True | |
      | request_fee_waiver | False | |
      | users[0].release_other_names | Robin Former | |
      | users[0].release_sex | Female | |
      | users[0].release_race | White | |
      | spouses[0].release_other_names | Jamie Former | |
      | spouses[0].release_sex | Male | |
      | spouses[0].release_race | White | |
      | children[0].release_other_names | | |
      | children[0].release_sex | Female | |
      | children[0].release_race | White | |
      | children[1].release_other_names | | |
      | children[1].release_sex | Male | |
      | children[1].release_race | White | |
      | children[2].release_other_names | | |
      | children[2].release_sex | Female | |
      | children[2].release_race | White | |
      | parent_address_known | True | |
      | court_administrator_address | 15 West Kellogg Boulevard | |
      | court_administrator_city_state_zip | St. Paul, MN 55102 | |
      | felony_notices[0].person | users[0] | |
      | felony_notices[0].kind | minnesota | |
      | felony_notices[0].authority | Ramsey County, Minnesota | |
      | users[0].name.first | Robin | |
      | users[0].name.last | Original | |
      | users[0].birthdate | 01/02/1970 | |
      | users[0].address.address | 123 Example Street | |
      | users[0].address.city | St. Paul | |
      | users[0].address.state | MN | |
      | users[0].address.zip | 55101 | |
      | users[0].address.county | Ramsey | |
      | users[0].phone_number | 6125550100 | |
      | users[0].email | robin@example.com | |
      | interpreter_request | False | |
      | district_court_county | Ramsey | |
      | request_for_applicant_name_change | True | |
      | users1_name_first_change | Robin | |
      | users1_name_last_change | Newname | |
      | request_for_applicant_name_change_on_birth_record | False | |
      | request_sex_change_on_birth_record | False | |
      | replacement_birth_record | False | |
      | not_married | True | |
      | no_minor_children | False | |
      | parties_have_criminal_history | False | |
      | applicant_spouse_or_children_have_claim_interest_or_lien_in_Minnesota | parties_do_not_have_claim_interest_or_lien | |
      | users1_involved_in_victim_or_witness_protection | False | |
      | users1_inmate_in_correctional_facility_and_submitting_inmate_aff | False | |
      | users1_divorced_seeking_change_to_legal_name_on_birth_certificate | False | |
      | children.target_number | 3 | |
      | minor_children_listed_not_included_in_application | minor_children_included_yes | |
      | request_childrens_name_change | True | |
      | children[0].name.first | First | |
      | children[0].name.last | Child | |
      | children[0].birthdate | 01/02/2000 | |
      | children[1].name.first | Second | |
      | children[1].name.last | SurnameTwo | |
      | children[1].birthdate | 01/02/2014 | |
      | children[2].name.first | Third | |
      | children[2].name.last | SurnameThree | |
      | children[2].birthdate | 01/02/2015 | |
      | children[0].requested_first | First | |
      | children[0].requested_last | Newname | |
      | children[1].requested_first | Second | |
      | children[1].requested_last | Newname | |
      | children[2].requested_first | Third | |
      | children[2].requested_last | Newname | |
      | children[0].name_change_parent_role | legal_parent | |
      | children[0].name_change_parent_basis | birth_certificate | |
      | children[0].name_change_authority_uncertain | False | |
      | children[0].name_change_resident_six_months | True | |
      | children[0].name_change_same_home | True | |
      | children[0].name_change_relief | name_only | |
      | children[0].name_change_other_parent_status | none_unknown | |
      | children[0].name_change_shared_parent_confirmed | True | |
      | children[0].name_change_no_parent_on_certificate | True | |
      | children[0].name_change_no_marriage_presumption | True | |
      | children[0].name_change_no_recognition | True | |
      | children[0].name_change_no_parentage_order | True | |
      | children[1].name_change_parent_role | legal_parent | |
      | children[1].name_change_parent_basis | birth_certificate | |
      | children[1].name_change_authority_uncertain | False | |
      | children[1].name_change_resident_six_months | True | |
      | children[1].name_change_same_home | True | |
      | children[1].name_change_relief | name_only | |
      | children[1].name_change_other_parent_status | none_unknown | |
      | children[1].name_change_shared_parent_confirmed | True | |
      | children[1].name_change_no_parent_on_certificate | True | |
      | children[1].name_change_no_marriage_presumption | True | |
      | children[1].name_change_no_recognition | True | |
      | children[1].name_change_no_parentage_order | True | |
      | children[2].name_change_parent_role | legal_parent | |
      | children[2].name_change_parent_basis | birth_certificate | |
      | children[2].name_change_authority_uncertain | False | |
      | children[2].name_change_resident_six_months | True | |
      | children[2].name_change_same_home | True | |
      | children[2].name_change_relief | name_only | |
      | children[2].name_change_other_parent_status | none_unknown | |
      | children[2].name_change_shared_parent_confirmed | True | |
      | children[2].name_change_no_parent_on_certificate | True | |
      | children[2].name_change_no_marriage_presumption | True | |
      | children[2].name_change_no_recognition | True | |
      | children[2].name_change_no_parentage_order | True | |
      | spouse_other_relief | False | |
      | parent_service_method | personal_service | |
      | parent_notice_exception_court_confirmed | True | |
    Then I should see the phrase "This list is for children under 18"
    And I should see the phrase "Edit birth date"
    When I follow the review link containing "Edit birth date"
    And I get to "download Application_for_name_change" with this data:
      | var | value | trigger |
      | acknowledged_information_use | True | |
      | signature_timing | print | |
      | all_applicants_resident_six_months | True | |
      | request_fee_waiver | False | |
      | users[0].release_other_names | Robin Former | |
      | users[0].release_sex | Female | |
      | users[0].release_race | White | |
      | spouses[0].release_other_names | Jamie Former | |
      | spouses[0].release_sex | Male | |
      | spouses[0].release_race | White | |
      | children[0].release_other_names | | |
      | children[0].release_sex | Female | |
      | children[0].release_race | White | |
      | children[1].release_other_names | | |
      | children[1].release_sex | Male | |
      | children[1].release_race | White | |
      | children[2].release_other_names | | |
      | children[2].release_sex | Female | |
      | children[2].release_race | White | |
      | parent_address_known | True | |
      | court_administrator_address | 15 West Kellogg Boulevard | |
      | court_administrator_city_state_zip | St. Paul, MN 55102 | |
      | felony_notices[0].person | users[0] | |
      | felony_notices[0].kind | minnesota | |
      | felony_notices[0].authority | Ramsey County, Minnesota | |
      | users[0].name.first | Robin | |
      | users[0].name.last | Original | |
      | users[0].birthdate | 01/02/1970 | |
      | users[0].address.address | 123 Example Street | |
      | users[0].address.city | St. Paul | |
      | users[0].address.state | MN | |
      | users[0].address.zip | 55101 | |
      | users[0].address.county | Ramsey | |
      | users[0].phone_number | 6125550100 | |
      | users[0].email | robin@example.com | |
      | interpreter_request | False | |
      | district_court_county | Ramsey | |
      | request_for_applicant_name_change | True | |
      | users1_name_first_change | Robin | |
      | users1_name_last_change | Newname | |
      | request_for_applicant_name_change_on_birth_record | False | |
      | request_sex_change_on_birth_record | False | |
      | replacement_birth_record | False | |
      | not_married | True | |
      | no_minor_children | False | |
      | parties_have_criminal_history | False | |
      | applicant_spouse_or_children_have_claim_interest_or_lien_in_Minnesota | parties_do_not_have_claim_interest_or_lien | |
      | users1_involved_in_victim_or_witness_protection | False | |
      | users1_inmate_in_correctional_facility_and_submitting_inmate_aff | False | |
      | users1_divorced_seeking_change_to_legal_name_on_birth_certificate | False | |
      | children.target_number | 3 | |
      | minor_children_listed_not_included_in_application | minor_children_included_yes | |
      | request_childrens_name_change | True | |
      | children[0].name.first | First | |
      | children[0].name.last | Child | |
      | children[0].birthdate | 01/02/2013 | |
      | children[1].name.first | Second | |
      | children[1].name.last | SurnameTwo | |
      | children[1].birthdate | 01/02/2014 | |
      | children[2].name.first | Third | |
      | children[2].name.last | SurnameThree | |
      | children[2].birthdate | 01/02/2015 | |
      | children[0].requested_first | First | |
      | children[0].requested_last | Newname | |
      | children[1].requested_first | Second | |
      | children[1].requested_last | Newname | |
      | children[2].requested_first | Third | |
      | children[2].requested_last | Newname | |
      | children[0].name_change_parent_role | legal_parent | |
      | children[0].name_change_parent_basis | birth_certificate | |
      | children[0].name_change_authority_uncertain | False | |
      | children[0].name_change_resident_six_months | True | |
      | children[0].name_change_same_home | True | |
      | children[0].name_change_relief | name_only | |
      | children[0].name_change_other_parent_status | none_unknown | |
      | children[0].name_change_no_parent_on_certificate | True | |
      | children[0].name_change_no_marriage_presumption | True | |
      | children[0].name_change_no_recognition | True | |
      | children[0].name_change_no_parentage_order | True | |
      | children[1].name_change_parent_role | legal_parent | |
      | children[1].name_change_parent_basis | birth_certificate | |
      | children[1].name_change_authority_uncertain | False | |
      | children[1].name_change_resident_six_months | True | |
      | children[1].name_change_same_home | True | |
      | children[1].name_change_relief | name_only | |
      | children[1].name_change_other_parent_status | none_unknown | |
      | children[1].name_change_no_parent_on_certificate | True | |
      | children[1].name_change_no_marriage_presumption | True | |
      | children[1].name_change_no_recognition | True | |
      | children[1].name_change_no_parentage_order | True | |
      | children[2].name_change_parent_role | legal_parent | |
      | children[2].name_change_parent_basis | birth_certificate | |
      | children[2].name_change_authority_uncertain | False | |
      | children[2].name_change_resident_six_months | True | |
      | children[2].name_change_same_home | True | |
      | children[2].name_change_relief | name_only | |
      | children[2].name_change_other_parent_status | none_unknown | |
      | children[2].name_change_no_parent_on_certificate | True | |
      | children[2].name_change_no_marriage_presumption | True | |
      | children[2].name_change_no_recognition | True | |
      | children[2].name_change_no_parentage_order | True | |
      | parent_notice_exception_court_confirmed | True | |
    Then I download "criminal_history_releases.pdf"
    And the downloaded PDF "criminal_history_releases.pdf" should contain "First Child"

  @county_edit
  Scenario: Changing filing county recalculates district and order count
    Given I start the interview at "Application_for_name_change.yml"
    And the maximum seconds for each step is 90
    When I get to "download Application_for_name_change" with this data:
      | var | value | trigger |
      | acknowledged_information_use | True | |
      | signature_timing | print | |
      | all_applicants_resident_six_months | True | |
      | request_fee_waiver | False | |
      | users[0].release_other_names | Robin Former | |
      | users[0].release_sex | Female | |
      | users[0].release_race | White | |
      | spouses[0].release_other_names | Jamie Former | |
      | spouses[0].release_sex | Male | |
      | spouses[0].release_race | White | |
      | children[0].release_other_names | | |
      | children[0].release_sex | Female | |
      | children[0].release_race | White | |
      | children[1].release_other_names | | |
      | children[1].release_sex | Male | |
      | children[1].release_race | White | |
      | children[2].release_other_names | | |
      | children[2].release_sex | Female | |
      | children[2].release_race | White | |
      | parent_address_known | True | |
      | court_administrator_address | 15 West Kellogg Boulevard | |
      | court_administrator_city_state_zip | St. Paul, MN 55102 | |
      | felony_notices[0].person | users[0] | |
      | felony_notices[0].kind | minnesota | |
      | felony_notices[0].authority | Ramsey County, Minnesota | |
      | users[0].name.first | Robin | |
      | users[0].name.last | Original | |
      | users[0].birthdate | 01/02/1970 | |
      | users[0].address.address | 123 Example Street | |
      | users[0].address.city | Minneapolis | |
      | users[0].address.state | MN | |
      | users[0].address.zip | 55487 | |
      | users[0].address.county | Hennepin | |
      | users[0].phone_number | 6125550100 | |
      | users[0].email | robin@example.com | |
      | interpreter_request | False | |
      | district_court_county | Hennepin | |
      | request_for_applicant_name_change | True | |
      | users1_name_first_change | Robin | |
      | users1_name_last_change | Newname | |
      | request_for_applicant_name_change_on_birth_record | False | |
      | request_sex_change_on_birth_record | False | |
      | replacement_birth_record | False | |
      | not_married | False | |
      | no_minor_children | True | |
      | parties_have_criminal_history | False | |
      | applicant_spouse_or_children_have_claim_interest_or_lien_in_Minnesota | parties_do_not_have_claim_interest_or_lien | |
      | users1_involved_in_victim_or_witness_protection | False | |
      | users1_inmate_in_correctional_facility_and_submitting_inmate_aff | False | |
      | users1_divorced_seeking_change_to_legal_name_on_birth_certificate | False | |
      | application_includes_spouse | yes_includes_spouse | |
      | spouses[0].name.first | Jamie | |
      | spouses[0].name.last | Spouse | |
      | spouses[0].birthdate | 02/03/1972 | |
      | request_applicant_spouse_name_change | True | |
      | spouses_name_first_change | Jamie | |
      | spouses_name_last_change | Newname | |
      | spouses[0].address.address | 456 Sample Avenue | |
      | spouses[0].address.city | St. Paul | |
      | spouses[0].address.state | MN | |
      | spouses[0].address.zip | 55101 | |
      | spouses[0].phone_number | 6515550123 | |
      | spouses[0].email | jamie@example.com | |
      | spouse_other_relief | False | |
      | parent_service_method | personal_service | |
      | parent_notice_exception_court_confirmed | True | |
    Then I download "proposed_name_change_order.pdf"
    And the downloaded PDF "proposed_name_change_order.pdf" should contain "IT IS ORDERED that:" exactly 2 times
    When I follow the review link containing "Edit answers"
    And I follow the review link containing "County where you will file"
    And I get to "Application for name change review screen" with this data:
      | var | value | trigger |
      | district_court_county | Ramsey | |
    When I tap to continue
    Then the question id should be "download Application_for_name_change"
    When I discard the previous download "proposed_name_change_order.pdf"
    And I download "proposed_name_change_order.pdf"
    Then the downloaded PDF "proposed_name_change_order.pdf" should contain "IT IS ORDERED that:" exactly 1 times
    And the downloaded PDF "proposed_name_change_order.pdf" should contain "Second"
    And the downloaded PDF "proposed_name_change_order.pdf" should not contain "Fourth"
    When I follow the review link containing "Edit answers"
    And I follow the review link containing "County where you will file"
    And I get to "Application for name change review screen" with this data:
      | var | value | trigger |
      | district_court_county | Hennepin | |
    When I tap to continue
    Then the question id should be "download Application_for_name_change"
    When I discard the previous download "proposed_name_change_order.pdf"
    And I download "proposed_name_change_order.pdf"
    Then the downloaded PDF "proposed_name_change_order.pdf" should contain "IT IS ORDERED that:" exactly 2 times
    And the downloaded PDF "proposed_name_change_order.pdf" should contain "Fourth"
    When I download "Application_for_name_change_next_steps.pdf"
    Then the downloaded PDF "Application_for_name_change_next_steps.pdf" should contain "February 2026"

  @dependent_household
  Scenario: An older dependent keeps their actual relationship in the affidavit
    Given I start the interview at "Application_for_name_change.yml"
    And the maximum seconds for each step is 90
    When I get to "download Application_for_name_change" with this data:
      | var | value | trigger |
      | acknowledged_information_use | True | |
      | signature_timing | print | |
      | all_applicants_resident_six_months | True | |
      | request_fee_waiver | True | |
      | users[0].release_other_names | Robin Former | |
      | users[0].release_sex | Female | |
      | users[0].release_race | White | |
      | users[0].name.first | Robin | |
      | users[0].name.last | Original | |
      | users[0].birthdate | 01/02/1970 | |
      | users[0].address.address | 123 Example Street | |
      | users[0].address.city | St. Paul | |
      | users[0].address.state | MN | |
      | users[0].address.zip | 55101 | |
      | users[0].address.county | Ramsey | |
      | users[0].phone_number | 6125550100 | |
      | users[0].email | robin@example.com | |
      | interpreter_request | False | |
      | district_court_county | Ramsey | |
      | request_for_applicant_name_change | True | |
      | users1_name_first_change | Robin | |
      | users1_name_last_change | Newname | |
      | request_for_applicant_name_change_on_birth_record | False | |
      | request_sex_change_on_birth_record | False | |
      | replacement_birth_record | False | |
      | not_married | True | |
      | no_minor_children | True | |
      | parties_have_criminal_history | False | |
      | applicant_spouse_or_children_have_claim_interest_or_lien_in_Minnesota | parties_do_not_have_claim_interest_or_lien | |
      | users1_involved_in_victim_or_witness_protection | False | |
      | users1_inmate_in_correctional_facility_and_submitting_inmate_aff | False | |
      | users1_divorced_seeking_change_to_legal_name_on_birth_certificate | False | |
      | fee_legal_services | False | |
      | fee_public_assistance | none | |
      | fee_household_people.there_are_any | True | |
      | fee_household_people[0].full_name | Pat Relative | |
      | fee_household_people[0].age | 65 | |
      | fee_household_people[0].relationship | dependent | |
      | fee_household_people[0].relationship_detail | mother | |
      | fee_household_people[0].monthly_take_home | 0 | |
      | fee_household_people.there_is_another | False | |
      | fee_income_types["job"] | True | |
      | fee_income_sources | Part-time job | |
      | fee_monthly_income | 500 | |
      | fee_income_is_average | False | |
      | fee_yearly_income | 6000 | |
      | fee_manual_below_guideline | True | |
      | spouse_other_relief | False | |
      | parent_service_method | personal_service | |
      | parent_notice_exception_court_confirmed | True | |
    Then I download "fee_waiver_affidavit.pdf"
    And the fee PDF should use the six official court pages
    And the downloaded PDF "fee_waiver_affidavit.pdf" field "household_size" should equal "2"
    And the downloaded PDF "fee_waiver_affidavit.pdf" field "household_1_name" should equal "Pat Relative"
    And the downloaded PDF "fee_waiver_affidavit.pdf" field "household_1_age" should equal "65"
    And the downloaded PDF "fee_waiver_affidavit.pdf" field "household_1_relationship" should equal "mother"
    And the downloaded PDF "fee_waiver_affidavit.pdf" should contain "6000.00"
