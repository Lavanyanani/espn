import { expect } from 'chai';

/***
 * This function returns an element list given a selector string
 * and expects to not have a length of 0
 * @param {String} selector that defines the elements
 * @returns {Element[]} the elements for that selector
 */
export async function getElements(selector) {
    const elements = await $$(selector);

    expect(elements.length > 0).to.equal(
        true,
        `No such elements - unable to locate elements "${selector}"`
    );

    return elements;
}
