import { When } from '@cucumber/cucumber'
import { clickColumnInRowWithText, clickElementWithText, findAndClick } from '../actions/clickElementAction.js';
import { blurElement } from '../actions/blurElement.js';
import { saveElementAttrValue, saveElementText, saveMultipleElementTexts, waitForSavedText } from '../check/saveAndRetrieveText.js';
import { selectPageOption } from '../actions/selectPageOption.js';
import { completeInput } from '../actions/completeInput.js';
import { clickColumnInRowWithTextAndStoreText } from '../actions/clickElementAction.js';
import { waitForTextToBeNotEmpty } from '../check/checkTextToBeNotEmpty.js';

When(
	/^I store the element's "([^"]*)?" text(?:, as "([^"]*)?")?$/, saveElementText
);

When(
	/^I store the element "([^"]*)?" attribute "([^"]*)?" value(?:, as "([^"]*)?")?$/, saveElementAttrValue)

When(
	/^I store the elements "([^"]*)?" text(?: using the following regular expression "([^"]*)")?$/, saveMultipleElementTexts
);

When(
	/^I click on the element "([^"]*)?" that (contains|matches) the text "([^"]*)?"( and store the text)?$/, clickElementWithText
);

When(
	/^I wait for the element "([^"]*)?" (not )?to contain the stored text(?:, as "([^"]*)?")?$/, waitForSavedText
);

When(
	/^I click on the column "([^"]*)?" of the row "([^"]*)?" that contains the text "([^"]*)?"$/, clickColumnInRowWithText
);

When(
	/^I remove focus from the element "([^"]*)?"$/, blurElement
);

When(
	/^I select the menu item "([^"]*)?" and the submenu "([^"]*)?"$/, selectPageOption
);

When(
	/^I complete the inputfield "([^"]*)?" with the text "([^"]*)?"$/, completeInput
);

When(
	/^I click on the element "([^"]*)?" until "([^"]*)?" is displayed and clickable$/, findAndClick
)

When(
	/^I click on the column "([^"]*)?" of the row "([^"]*)?" that contains the text "([^"]*)?" and store the column element's text, as "([^"]*)?"$/, clickColumnInRowWithTextAndStoreText
);

When(
    /^I wait on element's text "([^"]*)?" to not be empty$/, waitForTextToBeNotEmpty
  );
