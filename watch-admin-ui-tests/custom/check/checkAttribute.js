import { expect } from "chai";

/**
 * Check if the given element has the given attribute
 * @param  {String}   selector          Element selector
 * @param  {String}   falseCase         Whether to check for the class to exist
 *                                      or not ('has', 'does not have')
 * @param  {String}   attributeName     The attribute name
 */
export async function elementContainsAttribute(selector, falseCase, attributeName) {
    let element = null;
    try {
        element = await $(selector);
    } catch (err) {
        console.log(`Error encountered selecting element: ${err}`);
    }
    const hasAttribute = await element.getAttribute(attributeName) !== null;
    if (falseCase === 'does not have') {
        expect(hasAttribute).to.be.false;
    } else {
        expect(hasAttribute).to.be.true;
    }
};
