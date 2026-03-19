import { expect } from 'chai';

export async function elementContainsElement(selector, childSelector) {
    const childElement = await (await $(selector)).$(childSelector);

    expect(await childElement.isDisplayed(),
        `Expected element '${selector}' to contain the child element '${childSelector}' and to be displyed`).to.be.true;
}
