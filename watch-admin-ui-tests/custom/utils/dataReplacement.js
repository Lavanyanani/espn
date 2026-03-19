
import fs from 'fs-extra';
import path from 'path';
import yaml from 'js-yaml';

const defaultDelimiter = { open: '{', close: '}' };

export const dataReplacement = {
	/**
	 * Given a feature path it looks for a .yml file with the same feature name,
	 * Starts from the directory given as a second argument and saves the data in browser.replaces
	 * All .yml files in parent directories are loaded also
	 * @param {string} featurePath 
	 * @param {string} directoryToLookFor
	 * @returns {undefined}
	 */
	loadDataFiles: (featurePath, directoryToLookFor) => {
		let yamlDataObjects = [];

		featurePath = featurePath.replace(process.cwd(), '').replace('.feature', '.yml');
		let directories = featurePath.split('/');

		for (let i = 1; i < directories.length - 1; i++) {
			const subDirPath = path.join(process.cwd(), directoryToLookFor, directories.slice(0, i).join('/'));
			const files = fs.readdirSync(subDirPath);

			for (const file of files) {
				const filePath = path.join(subDirPath, file);
				const fileStat = fs.statSync(filePath);

				if (!fileStat.isDirectory()) {
					let yamlData = yaml.load(fs.readFileSync(filePath), 'utf8');
					yamlDataObjects.push(yamlData);
				}
			}
		}
		yamlDataObjects.push(yaml.load(fs.readFileSync(path.join(process.cwd(), directoryToLookFor, featurePath)), 'utf8'));
		browser.replaces = Object.assign({}, ...yamlDataObjects);
	},
	/**
	* Given a key returns the value specified in the data yaml files
	* If the the value is an object looks for the test environment key
	* @param {string} dataKey node to look for
	* @return {undefined} the value or undefined
	*/
	getFileData: (dataKey) => {
		if (browser.replaces[dataKey]) {
			if (typeof browser.replaces[dataKey] === 'string') {
				return browser.replaces[dataKey];
			} else {
				return browser.replaces[dataKey][process.env.CSETEST_ENVIRONMENT];
			}
		}
	},
	/**
	 * Replaces key values inside the given cucumber step with data retrieved from a given helper function
	 * @param {object} step cucumber's step object
	 * @param {function} dataFunction given a key returns a value
	 * @return {undefined} 
	 */
	replaceStepKeysValues: async (step, dataFunction) => {
		await replaceStepTextParameters(step, dataFunction);
		await replaceStepArguments(step, dataFunction);
	},
	/**
	 * Given a text replaces the sections wrapped with curly brackets and returns a new string
	 * if a section doesn't match it is kept untouched
	 * @param {string} text string to be replaced
	 * @param {function} dataFetchFunction function that retrieves the values to be replaced
	 * @param {Object} characterDelimiters object with open and close character to define substrings {open:"", close:""}. Default set is {}
	 * @return {string} text with curly bracket sections replaced
	 */
	replaceSubStrings: async (text, dataFetchFunction, characterDelimiters = defaultDelimiter) => {
		let matches = text?.match(new RegExp(`(?<=${characterDelimiters.open})[^${characterDelimiters.close}]+`, 'g'));

		if (matches) {
			for (let match of matches) {
				let value = await dataFetchFunction(match);

				if (value ?? false) {
					text = text.replace(`${characterDelimiters.open}${match}${characterDelimiters.close}`, value);
				}
			};
		}

		return text;
	},

};


/**
 * Replace key values present in the text of the given cucumber's step
 * Only looks for keys inside double quotes
 * @param {object} step cucumber step object
 * @param {function} dataFetchFunction function that retrieves the values to be replaced
 * @return {undefined} 
*/
async function replaceStepTextParameters(step, dataFetchFunction) {
	let parameters = step.text.match(/(?<=")[^"]+/g);

	if (parameters) {
		for (let param of parameters) {
			let value = await dataFetchFunction(param);

			if (value ?? false) {
				step.text = step.text.replace(param, value);
			} else {
				step.text = step.text.replace(param, await dataReplacement.replaceSubStrings(param, dataFetchFunction));
			}
		};
	}
}

/**
 * Replaces keys in the arguments of a given cucumber's step object (data tables and doc strings)
 * @param {object} step cucumber step
 * @param {function} dataFetchFunction function that retrieves the values to replace
 * @return {undefined} 
*/
async function replaceStepArguments(step, dataFetchFunction) {
	if (step.argument) {
		if (step.argument.docString) {
			let value = await dataFetchFunction(step.argument.docString.content);

			if (value ?? false) {
				step.argument.docString.content = value;
			} else {
				step.argument.docString.content = await dataReplacement.replaceSubStrings(step.argument.docString.content, dataFetchFunction);
			}
		} else if (step.argument.dataTable) {
			for (let row of step.argument.dataTable.rows) {
				for (let cell of row.cells) {
					let value = await dataFetchFunction(cell.value);

					if (value ?? false) {
						cell.value = value;
					} else {
						cell.value = await dataReplacement.replaceSubStrings(cell.value, dataFetchFunction);
					}
				}
			}
		}
	}
};
