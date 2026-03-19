import { expect } from 'chai';
import { getElements } from './locateElements.js';

/**
 * Check if a list of element's text matches or equals a given string list
 * @param {string} selector - css/xpath selector
 * @param {string} criteria - used to compare items' text (equals | matches a regular expression)
 * @param {string} anyOrder - if the elements should be in order
 * @param {string[]} stringList - expected string list
 * @returns {undefined}
 */
export async function compareElementList(selector, criteria, stringList, anyOrder) {
	const expectedList = stringList.split('\n');
	const elementsText = await (await getElements(selector)).map(element => element.getText());

	if (anyOrder) {
		if (criteria === 'equals') {
			elementsText.forEach((text) => {
				expect(expectedList).to.include(text, `Element "${text}" not included in "${expectedList}"`);
			});
		} else {
			elementsText.forEach((text) => {
				// eslint-disable-next-line no-unused-expressions, jasmine/expect-single-argument
				expect(expectedList.find(item => text.match(new RegExp(item))),
					`Element "${text}" doesn't match any item in "${expectedList}"`).to.exist;
			});
		}
	} else if (criteria === 'equals') {
		for (var i = 0; i < Math.min(elementsText.length, expectedList.length); i++) {
			expect(elementsText[i]).to.equal(expectedList[i], `Fails at element ${selector}(${i + 1})`);
		}
	} else {
		for (var j = 0; j < Math.min(elementsText.length, expectedList.length); j++) {
			expect(elementsText[j]).to.match(new RegExp(expectedList[j]), `Fails at element ${selector}(${j + 1})`);
		}
	}

	expect(expectedList.length).to.equal(elementsText.length, `Expected list has a different length than the selected with "${selector}"`);
}
