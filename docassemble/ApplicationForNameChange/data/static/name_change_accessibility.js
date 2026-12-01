'use strict';

// Keep the visible Edit label and identify its answer for assistive technology.
function labelNameChangeReviewButtons() {
  for (const button of document.querySelectorAll('.da-review-action-button')) {
    const answer = button.parentElement.querySelector('p');
    const label = (answer?.querySelector('strong')?.textContent || answer?.textContent || '')
      .trim().replace(/:\s*$/, '');
    if (label) {
      button.setAttribute('aria-label', /^edit\b/i.test(label) ? label : 'Edit ' + label);
    }
  }
}

document.addEventListener('DOMContentLoaded', labelNameChangeReviewButtons);
$(document).on('daPageLoad', labelNameChangeReviewButtons);
