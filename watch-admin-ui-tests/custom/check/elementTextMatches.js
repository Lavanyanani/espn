import { expect } from "chai";

/**
 * Checks if the text of a single element matches a regular expression
 *
 * @param {string} selector  - Element selector
 * @param {string} regexString - A regex to match the text of the element against.
 */
export async function elementTextMatches(selector, regexString) {
    let regExp = new RegExp(regexString);
    expect(await $(selector).getText()).to.match(regExp,
        `Expected element "${selector}" text to match "${regexString}"`);
}
