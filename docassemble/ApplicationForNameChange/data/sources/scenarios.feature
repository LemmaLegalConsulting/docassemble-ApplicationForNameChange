Feature: Narrative regression scenarios

  @adult_no_family
  Scenario: Robin applies alone with no criminal history
    # Only applicable people and requests should be gathered; entered data and overflow must survive document assembly.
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
      | spouse_other_relief | False | |
      | parent_service_method | personal_service | |
      | parent_notice_exception_court_confirmed | True | |
    Then I should see the link to "https://www.lawhelpmn.org/self-help-library/legal-resource/name-change-minnesota-court-forms-and-information"
    And I download "Application_for_name_change.pdf"
    And the downloaded PDF "Application_for_name_change.pdf" should contain "Robin"
    And I download "proposed_name_change_order.pdf"
    And the downloaded PDF "proposed_name_change_order.pdf" should contain "Robin"
    And I download "criminal_history_releases.pdf"
    And the downloaded PDF "criminal_history_releases.pdf" should contain "Robin Former"

    When I follow the review link containing "Edit answers"
    And I follow the review link containing "Your new name:"
    And I get to "Application for name change review screen" with this data:
      | var | value | trigger |
      | users1_name_last_change | Reviewed | |
    Then I should see the phrase "Robin Reviewed"
    When I tap to continue
    And I get to "download Application_for_name_change" with this data:
      | var | value | trigger |
      | request_fee_waiver | False | |
    Then I download "Application_for_name_change.pdf"
    And the downloaded PDF "Application_for_name_change.pdf" should contain "Reviewed"
    When I download "proposed_name_change_order.pdf"
    Then the downloaded PDF "proposed_name_change_order.pdf" should contain "Robin Reviewed"

  @spouse_not_applying
  Scenario: Robin lists a spouse who is not applying
    # Only applicable people and requests should be gathered; entered data and overflow must survive document assembly.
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
      | not_married | False | |
      | no_minor_children | True | |
      | parties_have_criminal_history | False | |
      | applicant_spouse_or_children_have_claim_interest_or_lien_in_Minnesota | parties_do_not_have_claim_interest_or_lien | |
      | users1_involved_in_victim_or_witness_protection | False | |
      | users1_inmate_in_correctional_facility_and_submitting_inmate_aff | False | |
      | users1_divorced_seeking_change_to_legal_name_on_birth_certificate | False | |
      | application_includes_spouse | no_includes_spouse | |
      | spouses[0].name.first | Jamie | |
      | spouses[0].name.last | Spouse | |
      | spouses[0].birthdate | 01/02/1970 | |
      | spouse_other_relief | False | |
      | parent_service_method | personal_service | |
      | parent_notice_exception_court_confirmed | True | |
    Then I should see the link to "https://www.lawhelpmn.org/self-help-library/legal-resource/name-change-minnesota-court-forms-and-information"
    And I download "Application_for_name_change.pdf"
    And the downloaded PDF "Application_for_name_change.pdf" should contain "Robin"
    And I download "proposed_name_change_order.pdf"
    And the downloaded PDF "proposed_name_change_order.pdf" should contain "Robin"
    And I download "criminal_history_releases.pdf"
    And the downloaded PDF "criminal_history_releases.pdf" should contain "Robin Former"

  @three_children
  Scenario: Robin includes three children with distinct surnames
    # Only applicable people and requests should be gathered; entered data and overflow must survive document assembly.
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
    Then I should see the link to "https://www.lawhelpmn.org/self-help-library/legal-resource/name-change-minnesota-court-forms-and-information"
    And I download "Application_for_name_change.pdf"
    And the downloaded PDF "Application_for_name_change.pdf" should contain "Robin"
    And the downloaded PDF "Application_for_name_change.pdf" should contain "SurnameTwo"
    And the downloaded PDF "Application_for_name_change.pdf" should contain "SurnameThree"
    And I download "proposed_name_change_order.pdf"
    And the downloaded PDF "proposed_name_change_order.pdf" should contain "Robin"
    And I download "criminal_history_releases.pdf"
    And the downloaded PDF "criminal_history_releases.pdf" should contain "Robin Former"
    And the downloaded PDF "criminal_history_releases.pdf" should contain "SurnameTwo"
    And the downloaded PDF "criminal_history_releases.pdf" should contain "SurnameThree"

  @birth_record_and_history
  Scenario: Robin requests birth-record relief and discloses a felony
    # Only applicable people and requests should be gathered; entered data and overflow must survive document assembly.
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
      | request_for_applicant_name_change_on_birth_record | True | |
      | request_sex_change_on_birth_record | True | |
      | replacement_birth_record | True | |
      | not_married | True | |
      | no_minor_children | True | |
      | parties_have_criminal_history | True | |
      | applicant_spouse_or_children_have_claim_interest_or_lien_in_Minnesota | parties_do_not_have_claim_interest_or_lien | |
      | users1_involved_in_victim_or_witness_protection | False | |
      | users1_inmate_in_correctional_facility_and_submitting_inmate_aff | False | |
      | users1_divorced_seeking_change_to_legal_name_on_birth_certificate | False | |
      | users1_name_first_change_birth_record | Robin | |
      | users1_name_last_change_birth_record | Newname | |
      | sex_current | F | |
      | sex_change | X | |
      | keep_former_name_confidential | True | |
      | keep_former_sex_confidential | True | |
      | criminal_history | Robin Original: one disclosed felony. | |
      | parties_with_criminal_history | True | |
      | felony_count | 1 | |
      | party1_with_offense | Robin Original | |
      | party1_name_of_offense | Example offense | |
      | party1_date_of_offense | 01/02/2005 | |
      | party1_state_of_offense | Minnesota | |
      | spouse_other_relief | False | |
      | parent_service_method | personal_service | |
      | parent_notice_exception_court_confirmed | True | |
    Then I should see the link to "https://www.lawhelpmn.org/self-help-library/legal-resource/name-change-minnesota-court-forms-and-information"
    And I download "Application_for_name_change.pdf"
    And the downloaded PDF "Application_for_name_change.pdf" should contain "Robin"
    And I download "proposed_name_change_order.pdf"
    And the downloaded PDF "proposed_name_change_order.pdf" should contain "Robin"
    And I download "criminal_history_releases.pdf"
    And the downloaded PDF "criminal_history_releases.pdf" should contain "Robin Former"

    And I download "SOP105.pdf"
    And the downloaded PDF "SOP105.pdf" should contain "Affidavit of Service"
    And I download "Application_for_name_change_next_steps.pdf"
    And the downloaded PDF "Application_for_name_change_next_steps.pdf" should contain "Affidavit of Service - Combined"
    And the downloaded PDF "Application_for_name_change_next_steps.pdf" should contain "which delivery method is allowed"

  @land_and_long_names
  Scenario: Alexandria receives guidance when the full property description does not fit
    # Preserve the full synthetic property answer; no extra pages or shortened facts are allowed.
    Given I start the interview at "Application_for_name_change.yml"
    And the maximum seconds for each step is 90
    When I get to "native form capacity" with this data:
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
      | users1_name_first_change | Alexandria-Cassandra | |
      | users1_name_last_change | Rivera-Montgomery-Washington | |
      | request_for_applicant_name_change_on_birth_record | False | |
      | request_sex_change_on_birth_record | False | |
      | replacement_birth_record | False | |
      | not_married | True | |
      | no_minor_children | True | |
      | parties_have_criminal_history | False | |
      | applicant_spouse_or_children_have_claim_interest_or_lien_in_Minnesota | parties_have_claim_interest_or_lien | |
      | users1_involved_in_victim_or_witness_protection | False | |
      | users1_inmate_in_correctional_facility_and_submitting_inmate_aff | False | |
      | users1_divorced_seeking_change_to_legal_name_on_birth_certificate | False | |
      | name_of_person_and_description_of_person_with_claim_interest_or_lien | Robin Original. Synthetic property description for overflow testing. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County. Lot 1, Block 2, Example Addition, Ramsey County.  | |
      | spouse_other_relief | False | |
      | parent_service_method | personal_service | |
      | parent_notice_exception_court_confirmed | True | |
    Then the question id should be "native form capacity"
    And I should see the phrase "This app does not add extra pages or shorten your information to make it fit."
    And I should see the phrase "Keep your full legal names and all required facts."
    And I should see the link to "https://mncourts.gov/help-topics/self-help-centers"
    And the packet does not offer "Application_for_name_change.pdf"
    And the packet does not offer "proposed_name_change_order.pdf"
    And the packet does not offer "criminal_history_releases.pdf"

  @remove_children
  Scenario: Robin removes children after completing the application
    # Only applicable people and requests should be gathered; entered data and overflow must survive document assembly.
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
    When I follow the review link containing "Edit answers"
    And I follow the review link containing "Children under 18"
    And I get to "Application for name change review screen" with this data:
      | var | value | trigger |
      | no_minor_children | True | |
    When I tap to continue
    Then the question id should be "download Application_for_name_change"
    Then I download "Application_for_name_change.pdf"
    And the downloaded PDF "Application_for_name_change.pdf" should not contain "SurnameTwo"
    And the downloaded PDF "Application_for_name_change.pdf" should not contain "SurnameThree"
    And I download "proposed_name_change_order.pdf"
    And the downloaded PDF "proposed_name_change_order.pdf" should contain "Robin"
    And I download "criminal_history_releases.pdf"
    And the downloaded PDF "criminal_history_releases.pdf" should contain "Robin Former"
    And the downloaded PDF "criminal_history_releases.pdf" should not contain "SurnameTwo"

  @spouse_applying
  Scenario: Robin and Jamie both request new names
    # Only applicable people and requests should be gathered; entered data and overflow must survive document assembly.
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
    Then I should see the link to "https://www.lawhelpmn.org/self-help-library/legal-resource/name-change-minnesota-court-forms-and-information"
    And I download "Application_for_name_change.pdf"
    And the downloaded PDF "Application_for_name_change.pdf" should contain "Robin"
    And the downloaded PDF "Application_for_name_change.pdf" should contain "Jamie"
    And the downloaded PDF "Application_for_name_change.pdf" should contain "jamie@example.com"
    And I download "proposed_name_change_order.pdf"
    And the downloaded PDF "proposed_name_change_order.pdf" should contain "Robin"
    And I download "criminal_history_releases.pdf"
    And the downloaded PDF "criminal_history_releases.pdf" should contain "Robin Former"

  @children_not_applying
  Scenario: Robin lists a child who is not applying
    # Only applicable people and requests should be gathered; entered data and overflow must survive document assembly.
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
      | children.target_number | 1 | |
      | children[0].name.first | Casey | |
      | children[0].name.last | Child | |
      | children[0].birthdate | 03/04/2014 | |
      | minor_children_listed_not_included_in_application | minor_children_included_no | |
      | spouse_other_relief | False | |
      | parent_service_method | personal_service | |
      | parent_notice_exception_court_confirmed | True | |
    Then I should see the link to "https://www.lawhelpmn.org/self-help-library/legal-resource/name-change-minnesota-court-forms-and-information"
    And I download "Application_for_name_change.pdf"
    And the downloaded PDF "Application_for_name_change.pdf" should contain "Robin"
    And the downloaded PDF "Application_for_name_change.pdf" should contain "Casey"
    And I download "proposed_name_change_order.pdf"
    And the downloaded PDF "proposed_name_change_order.pdf" should contain "Robin"
    And I download "criminal_history_releases.pdf"
    And the downloaded PDF "criminal_history_releases.pdf" should contain "Robin Former"

  @interpreter_needed
  Scenario: Robin requests a Hmong interpreter
    # Only applicable people and requests should be gathered; entered data and overflow must survive document assembly.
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
      | users[0].address.city | St. Paul | |
      | users[0].address.state | MN | |
      | users[0].address.zip | 55101 | |
      | users[0].address.county | Ramsey | |
      | users[0].phone_number | 6125550100 | |
      | users[0].email | robin@example.com | |
      | interpreter_request | True | |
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
      | interpreter_language | Hmong | |
      | spouse_other_relief | False | |
      | parent_service_method | personal_service | |
      | parent_notice_exception_court_confirmed | True | |
    Then I should see the link to "https://www.lawhelpmn.org/self-help-library/legal-resource/name-change-minnesota-court-forms-and-information"
    And I download "Application_for_name_change.pdf"
    And the downloaded PDF "Application_for_name_change.pdf" should contain "Robin"
    And the downloaded PDF "Application_for_name_change.pdf" should contain "Hmong"
    And I download "proposed_name_change_order.pdf"
    And the downloaded PDF "proposed_name_change_order.pdf" should contain "Robin"
    And I download "criminal_history_releases.pdf"
    And the downloaded PDF "criminal_history_releases.pdf" should contain "Robin Former"

  @fee_benefits
  Scenario: Robin receives SNAP and requests a fee waiver
    # Only applicable people and requests should be gathered; entered data and overflow must survive document assembly.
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
      | no_minor_children | True | |
      | parties_have_criminal_history | False | |
      | applicant_spouse_or_children_have_claim_interest_or_lien_in_Minnesota | parties_do_not_have_claim_interest_or_lien | |
      | users1_involved_in_victim_or_witness_protection | False | |
      | users1_inmate_in_correctional_facility_and_submitting_inmate_aff | False | |
      | users1_divorced_seeking_change_to_legal_name_on_birth_certificate | False | |
      | fee_legal_services | False | |
      | fee_public_assistance | listed | |
      | fee_benefits["SNAP"] | True | |
      | spouse_other_relief | False | |
      | parent_service_method | personal_service | |
      | parent_notice_exception_court_confirmed | True | |
    Then I should see the link to "https://www.lawhelpmn.org/self-help-library/legal-resource/name-change-minnesota-court-forms-and-information"
    And I download "Application_for_name_change.pdf"
    And the downloaded PDF "Application_for_name_change.pdf" should contain "Robin"
    And I download "proposed_name_change_order.pdf"
    And the downloaded PDF "proposed_name_change_order.pdf" should contain "Robin"
    And I download "criminal_history_releases.pdf"
    And the downloaded PDF "criminal_history_releases.pdf" should contain "Robin Former"
    And I download "fee_waiver_affidavit.pdf"
    And the fee PDF should use the six official court pages
    And the downloaded PDF "fee_waiver_affidavit.pdf" should contain "SNAP"
    And the downloaded PDF "fee_waiver_affidavit.pdf" field "benefit_3" should equal "/Yes"

  @fee_legal_aid
  Scenario: Robin has a legal aid lawyer
    # Only applicable people and requests should be gathered; entered data and overflow must survive document assembly.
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
      | no_minor_children | True | |
      | parties_have_criminal_history | False | |
      | applicant_spouse_or_children_have_claim_interest_or_lien_in_Minnesota | parties_do_not_have_claim_interest_or_lien | |
      | users1_involved_in_victim_or_witness_protection | False | |
      | users1_inmate_in_correctional_facility_and_submitting_inmate_aff | False | |
      | users1_divorced_seeking_change_to_legal_name_on_birth_certificate | False | |
      | fee_legal_services | True | |
      | fee_lawyer_name | Counsel Example | |
      | fee_lawyer_program | Legal Aid | |
      | spouse_other_relief | False | |
      | parent_service_method | personal_service | |
      | parent_notice_exception_court_confirmed | True | |
    Then I should see the link to "https://www.lawhelpmn.org/self-help-library/legal-resource/name-change-minnesota-court-forms-and-information"
    And I download "Application_for_name_change.pdf"
    And the downloaded PDF "Application_for_name_change.pdf" should contain "Robin"
    And I download "proposed_name_change_order.pdf"
    And the downloaded PDF "proposed_name_change_order.pdf" should contain "Robin"
    And I download "criminal_history_releases.pdf"
    And the downloaded PDF "criminal_history_releases.pdf" should contain "Robin Former"
    And I download "fee_waiver_affidavit.pdf"
    And the fee PDF should use the six official court pages
    And the downloaded PDF "fee_waiver_affidavit.pdf" should contain "Counsel Example"
    And the downloaded PDF "fee_waiver_affidavit.pdf" field "legal_services" should equal "/Yes"
    And the downloaded PDF "fee_waiver_affidavit.pdf" field "yearly_income" should equal ""

  @fee_full_financial
  Scenario: Robin explains expenses and assets for a fee waiver
    # Only applicable people and requests should be gathered; entered data and overflow must survive document assembly.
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
      | no_minor_children | True | |
      | parties_have_criminal_history | False | |
      | applicant_spouse_or_children_have_claim_interest_or_lien_in_Minnesota | parties_do_not_have_claim_interest_or_lien | |
      | users1_involved_in_victim_or_witness_protection | False | |
      | users1_inmate_in_correctional_facility_and_submitting_inmate_aff | False | |
      | users1_divorced_seeking_change_to_legal_name_on_birth_certificate | False | |
      | fee_legal_services | False | |
      | fee_public_assistance | none | |
      | fee_household_people.there_are_any | False | |
      | fee_income_types["job"] | True | |
      | fee_income_sources | Job | |
      | fee_monthly_income | 3000 | |
      | fee_income_is_average | False | |
      | fee_yearly_income | 36000 | |
      | fee_manual_below_guideline | False | |
      | fee_expense_housing | 2000 | |
      | fee_expense_utilities | 100 | |
      | fee_expense_food | 400 | |
      | fee_expense_car_payments | 0 | |
      | fee_expense_car_insurance | 0 | |
      | fee_expense_child_support | 0 | |
      | fee_expense_spousal_support | 0 | |
      | fee_expense_childcare | 0 | |
      | fee_expense_medical | 100 | |
      | fee_expense_phone | 50 | |
      | fee_expense_other | 0 | |
      | fee_debt | 1000 | |
      | fee_cash | 5 | |
      | fee_accounts | 10 | |
      | fee_property.there_are_any | False | |
      | fee_other_reasons | Medical emergency | |
      | spouse_other_relief | False | |
      | parent_service_method | personal_service | |
      | parent_notice_exception_court_confirmed | True | |
    Then I should see the link to "https://www.lawhelpmn.org/self-help-library/legal-resource/name-change-minnesota-court-forms-and-information"
    And I download "Application_for_name_change.pdf"
    And the downloaded PDF "Application_for_name_change.pdf" should contain "Robin"
    And I download "proposed_name_change_order.pdf"
    And the downloaded PDF "proposed_name_change_order.pdf" should contain "Robin"
    And I download "criminal_history_releases.pdf"
    And the downloaded PDF "criminal_history_releases.pdf" should contain "Robin Former"
    And I download "fee_waiver_affidavit.pdf"
    And the fee PDF should use the six official court pages
    And the downloaded PDF "fee_waiver_affidavit.pdf" should contain "Medical emergency"
    And the downloaded PDF "fee_waiver_affidavit.pdf" should contain "36000.00"

  @inmate_packet
  Scenario: Robin requests a first name change during confinement
    # Only applicable people and requests should be gathered; entered data and overflow must survive document assembly.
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
      | users1_inmate_in_correctional_facility_and_submitting_inmate_aff | True | |
      | users1_divorced_seeking_change_to_legal_name_on_birth_certificate | False | |
      | inmate_prior_name_change_request | False | |
      | inmate_name_change_reason | Match my identity | |
      | spouse_other_relief | False | |
      | parent_service_method | personal_service | |
      | parent_notice_exception_court_confirmed | True | |
    Then I should see the link to "https://www.lawhelpmn.org/self-help-library/legal-resource/name-change-minnesota-court-forms-and-information"
    And I download "Application_for_name_change.pdf"
    And the downloaded PDF "Application_for_name_change.pdf" should contain "Robin"
    And I download "proposed_name_change_order.pdf"
    And the downloaded PDF "proposed_name_change_order.pdf" should contain "Robin"
    And I download "criminal_history_releases.pdf"
    And the downloaded PDF "criminal_history_releases.pdf" should contain "Robin Former"
    And I download "inmate_name_change_affidavit.pdf"
    And the downloaded PDF "inmate_name_change_affidavit.pdf" should contain "Match my identity"

  @parent_known_address
  Scenario: Robin prepares notice for the children’s other parent
    # Only applicable people and requests should be gathered; entered data and overflow must survive document assembly.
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
      | parents_nonapplicant_name_first | Other | |
      | parents_nonapplicant_name_last | Parent | |
      | parents_nonapplicant_address_address | 456 Sample Avenue | |
      | parents_nonapplicant_city_state_zip | St. Paul, MN 55101 | |
      | children[0].name_change_parent_role | legal_parent | |
      | children[0].name_change_parent_basis | birth_certificate | |
      | children[0].name_change_authority_uncertain | False | |
      | children[0].name_change_resident_six_months | True | |
      | children[0].name_change_same_home | True | |
      | children[0].name_change_relief | name_only | |
      | children[0].name_change_other_parent_status | one_known | |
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
      | children[1].name_change_other_parent_status | one_known | |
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
      | children[2].name_change_other_parent_status | one_known | |
      | children[2].name_change_shared_parent_confirmed | True | |
      | children[2].name_change_no_parent_on_certificate | True | |
      | children[2].name_change_no_marriage_presumption | True | |
      | children[2].name_change_no_recognition | True | |
      | children[2].name_change_no_parentage_order | True | |
      | spouse_other_relief | False | |
      | parent_service_method | personal_service | |
      | parent_notice_exception_court_confirmed | True | |
    Then I should see the link to "https://www.lawhelpmn.org/self-help-library/legal-resource/name-change-minnesota-court-forms-and-information"
    And I download "Application_for_name_change.pdf"
    And the downloaded PDF "Application_for_name_change.pdf" should contain "Robin"
    And the downloaded PDF "Application_for_name_change.pdf" should contain "SurnameTwo"
    And the downloaded PDF "Application_for_name_change.pdf" should contain "SurnameThree"
    And I download "proposed_name_change_order.pdf"
    And the downloaded PDF "proposed_name_change_order.pdf" should contain "Robin"
    And I download "criminal_history_releases.pdf"
    And the downloaded PDF "criminal_history_releases.pdf" should contain "Robin Former"
    And the downloaded PDF "criminal_history_releases.pdf" should contain "SurnameTwo"
    And the downloaded PDF "criminal_history_releases.pdf" should contain "SurnameThree"
    And I download "parental_hearing_notice.pdf"
    And the downloaded PDF "parental_hearing_notice.pdf" should contain "Other Parent"
    And I download "parental_personal_service.pdf"
    And the downloaded PDF "parental_personal_service.pdf" should contain "Other Parent"

  @parent_unknown_address
  Scenario: Robin cannot find the children’s other parent
    # Only applicable people and requests should be gathered; entered data and overflow must survive document assembly.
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
      | parent_address_known | False | |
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
      | parents_nonapplicant_name_first | Other | |
      | parents_nonapplicant_name_last | Parent | |
      | parent_last_location | St. Paul | |
      | parent_last_employment | Unknown | |
      | parent_relatives | Relative at sample address | |
      | parent_search_efforts | Called the relative and searched for an address | |
      | children[0].name_change_parent_role | legal_parent | |
      | children[0].name_change_parent_basis | birth_certificate | |
      | children[0].name_change_authority_uncertain | False | |
      | children[0].name_change_resident_six_months | True | |
      | children[0].name_change_same_home | True | |
      | children[0].name_change_relief | name_only | |
      | children[0].name_change_other_parent_status | one_known | |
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
      | children[1].name_change_other_parent_status | one_known | |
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
      | children[2].name_change_other_parent_status | one_known | |
      | children[2].name_change_shared_parent_confirmed | True | |
      | children[2].name_change_no_parent_on_certificate | True | |
      | children[2].name_change_no_marriage_presumption | True | |
      | children[2].name_change_no_recognition | True | |
      | children[2].name_change_no_parentage_order | True | |
      | spouse_other_relief | False | |
      | parent_service_method | personal_service | |
      | parent_notice_exception_court_confirmed | True | |
    Then I should see the link to "https://www.lawhelpmn.org/self-help-library/legal-resource/name-change-minnesota-court-forms-and-information"
    And I download "Application_for_name_change.pdf"
    And the downloaded PDF "Application_for_name_change.pdf" should contain "Robin"
    And the downloaded PDF "Application_for_name_change.pdf" should contain "SurnameTwo"
    And the downloaded PDF "Application_for_name_change.pdf" should contain "SurnameThree"
    And I download "proposed_name_change_order.pdf"
    And the downloaded PDF "proposed_name_change_order.pdf" should contain "Robin"
    And I download "criminal_history_releases.pdf"
    And the downloaded PDF "criminal_history_releases.pdf" should contain "Robin Former"
    And the downloaded PDF "criminal_history_releases.pdf" should contain "SurnameTwo"
    And the downloaded PDF "criminal_history_releases.pdf" should contain "SurnameThree"
    And I download "parental_publication_request.pdf"
    And the downloaded PDF "parental_publication_request.pdf" should contain "Called the relative"

  @federal_felony_notice
  Scenario: Robin needs notice for a federal conviction
    # Only applicable people and requests should be gathered; entered data and overflow must survive document assembly.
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
      | felony_notices[0].kind | federal | |
      | felony_notices[0].authority | District of Minnesota | |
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
      | request_for_applicant_name_change_on_birth_record | True | |
      | request_sex_change_on_birth_record | True | |
      | replacement_birth_record | True | |
      | not_married | True | |
      | no_minor_children | True | |
      | parties_have_criminal_history | True | |
      | applicant_spouse_or_children_have_claim_interest_or_lien_in_Minnesota | parties_do_not_have_claim_interest_or_lien | |
      | users1_involved_in_victim_or_witness_protection | False | |
      | users1_inmate_in_correctional_facility_and_submitting_inmate_aff | False | |
      | users1_divorced_seeking_change_to_legal_name_on_birth_certificate | False | |
      | users1_name_first_change_birth_record | Robin | |
      | users1_name_last_change_birth_record | Newname | |
      | sex_current | F | |
      | sex_change | X | |
      | keep_former_name_confidential | True | |
      | keep_former_sex_confidential | True | |
      | criminal_history | Robin Original: one disclosed felony. | |
      | parties_with_criminal_history | True | |
      | felony_count | 1 | |
      | party1_with_offense | Robin Original | |
      | party1_name_of_offense | Example offense | |
      | party1_date_of_offense | 01/02/2005 | |
      | party1_state_of_offense | Minnesota | |
      | spouse_other_relief | False | |
      | parent_service_method | personal_service | |
      | parent_notice_exception_court_confirmed | True | |
    Then I should see the link to "https://www.lawhelpmn.org/self-help-library/legal-resource/name-change-minnesota-court-forms-and-information"
    And I download "Application_for_name_change.pdf"
    And the downloaded PDF "Application_for_name_change.pdf" should contain "Robin"
    And I download "proposed_name_change_order.pdf"
    And the downloaded PDF "proposed_name_change_order.pdf" should contain "Robin"
    And I download "criminal_history_releases.pdf"
    And the downloaded PDF "criminal_history_releases.pdf" should contain "Robin Former"
    And I download "felony_name_change_notices.pdf"
    And the downloaded PDF "felony_name_change_notices.pdf" should contain "District of Minnesota"
    And the downloaded PDF "felony_name_change_notices.pdf" should contain "Robin Newname"

  @divorce_exception
  Scenario: Robin returns to a birth name after divorce
    # Only applicable people and requests should be gathered; entered data and overflow must survive document assembly.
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
      | users1_divorced_seeking_change_to_legal_name_on_birth_certificate | True | |
      | divorce_exception_confirmed | True | |
      | spouse_other_relief | False | |
      | parent_service_method | personal_service | |
      | parent_notice_exception_court_confirmed | True | |
    Then I should see the link to "https://www.lawhelpmn.org/self-help-library/legal-resource/name-change-minnesota-court-forms-and-information"
    And I download "Application_for_name_change.pdf"
    And the downloaded PDF "Application_for_name_change.pdf" should contain "Robin"
    And I download "proposed_name_change_order.pdf"
    And the downloaded PDF "proposed_name_change_order.pdf" should contain "Robin"
    Then I should not see the phrase "Criminal history releases (NAM103)"


  @primary_minor
  Scenario: Seventeen-year-old Robin gets the minor-packet referral
    # Only applicable people and requests should be gathered; entered data and overflow must survive document assembly.
    Given I start the interview at "Application_for_name_change.yml"
    And the maximum seconds for each step is 90
    When I get to "adult applicant help" with this data:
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
      | users[0].birthdate | 01/02/2009 | |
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
      | spouse_other_relief | False | |
      | parent_service_method | personal_service | |
      | parent_notice_exception_court_confirmed | True | |
    Then the question id should be "adult applicant help"

  @residency_failure
  Scenario: Recent arrival Robin checks the residency requirement
    # Only applicable people and requests should be gathered; entered data and overflow must survive document assembly.
    Given I start the interview at "Application_for_name_change.yml"
    And the maximum seconds for each step is 90
    When I get to "residency help" with this data:
      | var | value | trigger |
      | acknowledged_information_use | True | |
      | signature_timing | print | |
      | all_applicants_resident_six_months | False | |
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
      | no_minor_children | True | |
      | parties_have_criminal_history | False | |
      | applicant_spouse_or_children_have_claim_interest_or_lien_in_Minnesota | parties_do_not_have_claim_interest_or_lien | |
      | users1_involved_in_victim_or_witness_protection | False | |
      | users1_inmate_in_correctional_facility_and_submitting_inmate_aff | False | |
      | users1_divorced_seeking_change_to_legal_name_on_birth_certificate | False | |
      | spouse_other_relief | False | |
      | parent_service_method | personal_service | |
      | parent_notice_exception_court_confirmed | True | |
    Then the question id should be "residency help"

  @no_relief
  Scenario: Robin selects no changes and gets an explanation
    # Only applicable people and requests should be gathered; entered data and overflow must survive document assembly.
    Given I start the interview at "Application_for_name_change.yml"
    And the maximum seconds for each step is 90
    When I get to "no relief selected" with this data:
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
      | request_for_applicant_name_change | False | |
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
      | spouse_other_relief | False | |
      | parent_service_method | personal_service | |
      | parent_notice_exception_court_confirmed | True | |
    Then the question id should be "no relief selected"

  @inmate_repeat
  Scenario: Robin made a previous request during this confinement
    # Only applicable people and requests should be gathered; entered data and overflow must survive document assembly.
    Given I start the interview at "Application_for_name_change.yml"
    And the maximum seconds for each step is 90
    When I get to "inmate repeat request help" with this data:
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
      | no_minor_children | True | |
      | parties_have_criminal_history | False | |
      | applicant_spouse_or_children_have_claim_interest_or_lien_in_Minnesota | parties_do_not_have_claim_interest_or_lien | |
      | users1_involved_in_victim_or_witness_protection | False | |
      | users1_inmate_in_correctional_facility_and_submitting_inmate_aff | True | |
      | users1_divorced_seeking_change_to_legal_name_on_birth_certificate | False | |
      | inmate_prior_name_change_request | True | |
      | spouse_other_relief | False | |
      | parent_service_method | personal_service | |
      | parent_notice_exception_court_confirmed | True | |
    Then the question id should be "inmate repeat request help"

  @minor_only
  Scenario: Robin only wants changes for children
    # Only applicable people and requests should be gathered; entered data and overflow must survive document assembly.
    Given I start the interview at "Application_for_name_change.yml"
    And the maximum seconds for each step is 90
    When I get to "minor only packet help" with this data:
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
      | request_for_applicant_name_change | False | |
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
    Then the question id should be "minor only packet help"

  @parent_not_exempt
  Scenario: Robin cannot confirm the unknown-parent exception
    # Only applicable people and requests should be gathered; entered data and overflow must survive document assembly.
    Given I start the interview at "Application_for_name_change.yml"
    And the maximum seconds for each step is 90
    When I get to "parent child referral" with this data:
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
      | children[0].name_change_no_parent_on_certificate | False | |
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
      | children[1].name_change_no_parent_on_certificate | False | |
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
      | children[2].name_change_no_parent_on_certificate | False | |
      | children[2].name_change_no_marriage_presumption | True | |
      | children[2].name_change_no_recognition | True | |
      | children[2].name_change_no_parentage_order | True | |
      | spouse_other_relief | False | |
      | parent_service_method | personal_service | |
      | parent_notice_exception_court_confirmed | True | |
    Then the question id should be "parent child referral"

  @release_age_boundary
  Scenario: Children just below and at age ten get the correct release coverage
    # Only applicable people and requests should be gathered; entered data and overflow must survive document assembly.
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
      | children[0].birthdate | 10/05/2016 | |
      | children[1].name.first | Second | |
      | children[1].name.last | SurnameTwo | |
      | children[1].birthdate | 10/04/2016 | |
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
    Then I download "criminal_history_releases.pdf"
    And the downloaded PDF "criminal_history_releases.pdf" should not contain "SurnameOne"
    And the downloaded PDF "criminal_history_releases.pdf" should contain "SurnameTwo"
    And the downloaded PDF "criminal_history_releases.pdf" should contain "SurnameThree"

  @hennepin_joint
  Scenario: Robin and Jamie prepare separate Hennepin orders
    # Only applicable people and requests should be gathered; entered data and overflow must survive document assembly.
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
    And the downloaded PDF "proposed_name_change_order.pdf" should contain "Robin"
    And the downloaded PDF "proposed_name_change_order.pdf" should contain "Jamie"
    And the downloaded PDF "proposed_name_change_order.pdf" should contain "IT IS ORDERED that:" exactly 2 times
    And I should see the phrase "Fourth Judicial District Supplemental Name Change Guide (February 2026)"

  @fee_below_guideline
  Scenario: Robin uses the below-guideline financial route
    # Only applicable people and requests should be gathered; entered data and overflow must survive document assembly.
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
      | no_minor_children | True | |
      | parties_have_criminal_history | False | |
      | applicant_spouse_or_children_have_claim_interest_or_lien_in_Minnesota | parties_do_not_have_claim_interest_or_lien | |
      | users1_involved_in_victim_or_witness_protection | False | |
      | users1_inmate_in_correctional_facility_and_submitting_inmate_aff | False | |
      | users1_divorced_seeking_change_to_legal_name_on_birth_certificate | False | |
      | fee_legal_services | False | |
      | fee_public_assistance | none | |
      | fee_household_people.there_are_any | False | |
      | fee_income_types["job"] | True | |
      | fee_income_sources | Job | |
      | fee_monthly_income | 500 | |
      | fee_income_is_average | False | |
      | fee_yearly_income | 6000 | |
      | fee_manual_below_guideline | True | |
      | fee_expense_housing | 2000 | |
      | fee_expense_utilities | 100 | |
      | fee_expense_food | 400 | |
      | fee_expense_car_payments | 0 | |
      | fee_expense_car_insurance | 0 | |
      | fee_expense_child_support | 0 | |
      | fee_expense_spousal_support | 0 | |
      | fee_expense_childcare | 0 | |
      | fee_expense_medical | 100 | |
      | fee_expense_phone | 50 | |
      | fee_expense_other | 0 | |
      | fee_debt | 1000 | |
      | fee_cash | 5 | |
      | fee_accounts | 10 | |
      | fee_property.there_are_any | False | |
      | fee_other_reasons | Medical emergency | |
      | spouse_other_relief | False | |
      | parent_service_method | personal_service | |
      | parent_notice_exception_court_confirmed | True | |
    Then I download "fee_waiver_affidavit.pdf"
    And the fee PDF should use the six official court pages
    And the downloaded PDF "fee_waiver_affidavit.pdf" should contain "6000.00"
    And the downloaded PDF "fee_waiver_affidavit.pdf" should not contain "Rent $2000"

  @fee_remove
  Scenario: Robin removes the fee waiver after entering financial details
    # Only applicable people and requests should be gathered; entered data and overflow must survive document assembly.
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
      | no_minor_children | True | |
      | parties_have_criminal_history | False | |
      | applicant_spouse_or_children_have_claim_interest_or_lien_in_Minnesota | parties_do_not_have_claim_interest_or_lien | |
      | users1_involved_in_victim_or_witness_protection | False | |
      | users1_inmate_in_correctional_facility_and_submitting_inmate_aff | False | |
      | users1_divorced_seeking_change_to_legal_name_on_birth_certificate | False | |
      | fee_legal_services | False | |
      | fee_public_assistance | none | |
      | fee_household_people.there_are_any | False | |
      | fee_income_types["job"] | True | |
      | fee_income_sources | Job | |
      | fee_monthly_income | 3000 | |
      | fee_income_is_average | False | |
      | fee_yearly_income | 36000 | |
      | fee_manual_below_guideline | False | |
      | fee_expense_housing | 2000 | |
      | fee_expense_utilities | 100 | |
      | fee_expense_food | 400 | |
      | fee_expense_car_payments | 0 | |
      | fee_expense_car_insurance | 0 | |
      | fee_expense_child_support | 0 | |
      | fee_expense_spousal_support | 0 | |
      | fee_expense_childcare | 0 | |
      | fee_expense_medical | 100 | |
      | fee_expense_phone | 50 | |
      | fee_expense_other | 0 | |
      | fee_debt | 1000 | |
      | fee_cash | 5 | |
      | fee_accounts | 10 | |
      | fee_property.there_are_any | False | |
      | fee_other_reasons | Medical emergency | |
      | spouse_other_relief | False | |
      | parent_service_method | personal_service | |
      | parent_notice_exception_court_confirmed | True | |
    When I follow the review link containing "Edit packet information"
    And I follow the review link containing "Fee waiver"
    And I get to "review packet choices" with this data:
      | var | value | trigger |
      | request_fee_waiver | False | |
    When I tap to continue
    Then the question id should be "download Application_for_name_change"
    And I should not see the phrase "Fee waiver affidavit (FEE102)"
    And I download "Application_for_name_change_next_steps.pdf"
    And the downloaded PDF "Application_for_name_change_next_steps.pdf" should not contain "Review and sign the confidential"

