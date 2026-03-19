import { Then } from '@cucumber/cucumber'
import { compareElementList } from '../check/compareListOfElements.js';
import { elementContainsElement } from '../check/childElements.js';
import { containsSavedText, textEqualsSavedText, textNotEqualsSavedText, columnElementsContainsText, columnContainsText } from '../check/saveAndRetrieveText.js';
import { elementContainsAttribute } from '../check/checkAttribute.js';
import { elementTextMatches } from '../check/elementTextMatches.js';
import { urlMatchesRegex } from '../check/urlMatchesRegex.js';
import { matchRegularExpressionString } from '../check/listOfElementsMatchesRegex.js';
import { matchEntitlementElementsAgainstRegularExpressionString } from '../check/checkAgainstAPI.js';
import { validatePagesSkip } from '../check/skipScenario.js';

/**
 * Check that a list of element's text matches with a given list of strings.
 */
Then(
	/^I expect the elements list "([^"]*)?" text to (equals|match) a given list "([^"]*)?"( in any order)?$/, compareElementList
);

/**
 * Check that the given element contains a specific element
 */
Then(
	/^I expect that the element "([^"]*)?" contains the element "([^"]*)?"$/, elementContainsElement
);

/**
 * Expect element's text to equals a stored text
 */
Then(
	/^I expect that element's "([^"]*)?" text to equal the stored text(?:, as "([^"]*)?")?$/, textEqualsSavedText
);

Then(
	/^I expect that element's "([^"]*)?" text not to equal the stored text(?:, as "([^"]*)?")?$/, textNotEqualsSavedText
);

Then(
	/^I expect that element's "([^"]*)?" text (not )?contains the stored text(?:, as "([^"]*)?")?$/, containsSavedText
);

Then(
	/^I expect that element "([^"]*)?" (has|does not have) the attribute "([^"]*)?"$/,
	elementContainsAttribute
);

Then(
    /^I expect that the element "([^"]*)?" matches the regular expression "([^"]*)?"$/,
    elementTextMatches
);

Then(
	/^I expect the url( not)? to match the regular expression "([^"]*)?"$/,
	urlMatchesRegex
  );

/**
 * Check that a list of element's text equals the regular expression.
 */
Then(
    /^I expect the elements list "([^"]*)?" text to match a regular expression "([^"]*)?"?$/, matchRegularExpressionString
);

Then(
    /^I expect the elements "([^"]*)?" to match the entitlement packages from the API$/, matchEntitlementElementsAgainstRegularExpressionString
);

Then(
    /^I expect that the column elements "([^"]*)?" (not )?contains the text "([^"]*)?"$/,
    columnElementsContainsText
)

Then(
    /^I expect there is (more than|only) one page, otherwise skip the test$/, validatePagesSkip
);

Then(
	/^I expect(?: either of)? the column(?:s)? "([^"]*)?" from "([^"]*)" table to contain the text "([^"]*)?"$/,
	columnContainsText
)
