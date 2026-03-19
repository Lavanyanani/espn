import { expect } from 'chai';
import { getElements } from '../check/locateElements.js';
import { saveText } from '../check/saveAndRetrieveText.js';

/**
 * Click on the element that matches a given text
 * @param {string} selector for the element
 * @param {string} criteria matches or contains a given text
 * @param {string} text to look for
 * @param {string} saveText optional before clicking
 * @returns {undefined} 
 */
export async function clickElementWithText(selector, criteria, expectedText, saveText) {
    let elements = await getElements(selector);
    let elementsText = await (elements.map(elem => elem.getText()));
    let elemIndex;

    if (criteria === 'matches') {
        let match = new RegExp(expectedText);
        elemIndex = elementsText.findIndex(text => match.test(text));
    } else {
        elemIndex = elementsText.findIndex(text => text.includes(expectedText));
    }

    // eslint-disable-next-line no-unused-expressions, jasmine/expect-single-argument
    expect(elements[elemIndex], `Expected to find '${selector}' with text '${expectedText}'`).to.not.be.undefined;
    if (saveText) {
        browser.savedText = await elements[elemIndex].getText();
    }
    await elements[elemIndex].click();
}

/**
 * Finds a row that contains a text and clicks on a given column item
 * @param {string} column css/xpath selector
 * @param {string} rowSelector css/xpath selector
 * @param {string} expectedText to click
 * @returns {undefined}
 */
export async function clickColumnInRowWithText(column, rowSelector, expectedText) {
    let rows = await getElements(rowSelector);
    let rowsText = await rows.map(elem => elem.getText());
    let elemIndex = rowsText.findIndex(text => text.includes(expectedText));

    // eslint-disable-next-line no-unused-expressions, jasmine/expect-single-argument
    expect(rows[elemIndex], `Expected to find a row with selector '${rowSelector}' that contains the text '${expectedText}'`).to.not.be.undefined;
    await rows[elemIndex].$(column).click();
}

export async function findAndClick(selector, expectedElement, maxRetry = 5) {
    let retryCount = 0, elementToClick = await $(selector);

    do {
        await elementToClick.click();
        await browser.pause(1000);
        retryCount++;
    } while (retryCount < maxRetry && !(await $(expectedElement).isClickable()))

    if (retryCount === maxRetry) {
        throw new Error(`Failed to find and click "${selector}" after ${maxRetry} attempts.`);
    }
}

export async function clickColumnInRowWithTextAndStoreText(column, rowSelector, expectedText, keyName) {
        let rows = await getElements(rowSelector);
        let rowsText = await rows.map(elem => elem.getText());
        let elemIndex = rowsText.findIndex(text => text.includes(expectedText));
    
        // eslint-disable-next-line no-unused-expressions, jasmine/expect-single-argument
        expect(rows[elemIndex], `Expected to find a row with selector '${rowSelector}' that contains the text '${expectedText}'`).to.not.be.undefined;
        let elementToClick = rows[elemIndex].$(column);
        if(keyName){
            saveText(elementToClick, keyName);
        }
        await elementToClick.click();
}