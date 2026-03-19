import { expect } from "chai";
import { getElements } from '../check/locateElements.js';

/**
 * Saves an element's text
 * @param {string} selector that defines the element
 * @param {string} key - the name if saved under a name
 * @returns {undefined}
 */
export async function saveElementText(selector, key) {
	if (!browser.savedText) {
		browser.savedText = {};
	}
	let saveAs = key ? key : 'unnamed';
	browser.savedText[saveAs] = await (await $(selector)).getText();
}

export async function saveText(element, key) {
	if (!browser.savedText) {
		browser.savedText = {};
	}
	let saveAs = key ? key : 'unnamed';
	browser.savedText[saveAs] = await await (element).getText();
}

/**
 * Expects the element's text selected by the parameter to be equal to the previously saved text
 * @param {string} selector that defines the elements
 * @param {string} key - the name if saved under a name
 * @returns {undefined}
 */
export async function textEqualsSavedText(selector, key) {
	const elementText = await (await $(selector)).getText();
	let savedAs = key ? key : 'unnamed';
	if (!browser.savedText || !browser.savedText[savedAs]) {
		throw new Error(`There were no text saved as: '${savedAs}'`);
	}
	expect(elementText).to.equal(
		browser.savedText[savedAs],
		`Element selected by: "${selector}`
	);
}

/**
 * Expects the element's text selected by the parameter not to be equal to the previously saved text
 * @param {string} selector that defines the elements
 * @param {string} key - the name if saved under a name
 * @returns {undefined}
 */
export async function textNotEqualsSavedText(selector, key) {
	const elementText = await (await $(selector)).getText();
	let savedAs = key ? key : 'unnamed';
	if (!browser.savedText || !browser.savedText[savedAs]) {
		throw new Error(`There were no text saved as: '${savedAs}'`);
	}
	expect(elementText).to.not.equal(
		browser.savedText[savedAs],
		`Element selected by: "${selector}`
	);
}

/**
 * Expects the element's text selected by the parameter to contain the previously saved text
 * @param {string} selector that defines the elements
 * @param {string} falseCase whether or not to expect element contains the saved text
 * @param {string} key - the name if saved under a name
 * @returns {undefined}
 */
export async function containsSavedText(selector, falseCase, key) {
	const elementText = await (await $(selector)).getText();
	let savedAs = key ? key : 'unnamed';
	if (!browser.savedText || !browser.savedText[savedAs]) {
		throw new Error(`There were no text saved as: '${savedAs}'`);
	}
	if (falseCase) {
		expect(elementText).to.not.include(
			browser.savedText[savedAs],
			`Element selected by: "${selector}`
		);
	} else
		expect(elementText).to.include(
			browser.savedText[savedAs],
			`Element selected by: "${selector}`
		);
}

export async function waitForSavedText(selector, falseCase, key) {
	let savedAs = key ? key : 'unnamed';
	if (!browser.savedText || !browser.savedText[savedAs]) {
		throw new Error(`There were no text saved as: '${savedAs}'`);
	}
	await browser.waitUntil(async () => {
		const elementText = await $(selector).getText();
		return elementText.includes(
			browser.savedText[savedAs]
		) !== !!falseCase;
	}, {
		timeoutMsg: `The element didn't contain the stored text after ${browser.config.waitforTimeout} seconds`,
		interval: 200
	});
}

export async function saveElementAttrValue(selector, attribute, key) {
	if (!browser.savedValue) {
		browser.savedValue = {};
	}
	let saveAs = key ? key : 'unnamed';
	browser.savedValue[saveAs] = await (await $(selector)).getAttribute(attribute)
}

export async function valueEqualsSavedValue(selector, attribute, key) {
	const elementValue = await (await $(selector)).getAttribute(attribute)
	let savedAs = key ? key : 'unnamed';
	if (!browser.savedValue || !browser.savedValue[savedAs]) {
		throw new Error(`There were no text saved as: '${savedAs}'`);
	}
	expect(elementValue).to.equal(
		browser.savedValue[savedAs],
		`Element selected by: "${selector}`
	)
}

export async function saveMultipleElementTexts(selector, regex) {
	if (!browser.savedText) {
		browser.savedText = [];
	}
	let regexObject = new RegExp(regex);

	const elements = await $$(selector);
	for (let i = 0; i < elements.length; i++) {
		const element = elements[i];
		let text = await element.getText();
		if (regex) {
			let textMatch = text.match(regexObject);
			if (textMatch && textMatch.length === 1) {
				text = textMatch[0];
			} else {
				text = textMatch.slice(1).join(' ');
			}
		}
		browser.savedText.push(text);
	}
}

export async function columnElementsContainsText(selector, falseCase, expectedText){
	const elementsText = await (await getElements(selector)).map(element => element.getText());
	
	const textIsPresent = elementsText.some(text => text.includes(expectedText));

    if (falseCase) {
        expect(textIsPresent).to.be.false;
    } else {
        expect(textIsPresent).to.be.true;
    }
	
}

export async function columnContainsText(columns, table, expectedText) {
    const columnArray = columns.split(',').map(column => column.trim());
    let rows = await $(table).$$('tbody tr:nth-child(odd)');

    for (const row of rows) {
        let rowHasText = false;
        for (const columnName of columnArray) {
            let columnElement = await row.$(columnName);

            if (columnElement) {
                let columnText = await columnElement.getText();
                if (columnText.toLowerCase().includes(expectedText.toLowerCase())) {
                    rowHasText = true;
                    break;
                }
            } 
        }

        if (!rowHasText) {
			throw new Error(`No columns in this row contain the expected text: "${expectedText}".`);
        }
    }
}
