import { expect } from "chai";

/**
 * Matches an url to a given regex
 * @param {String} stringRegex Regex expression we want to match
 * @returns {undefined}
 */
export const urlMatchesRegex = async (falseCase, stringRegex) => {
  /**
   * @type {String}
   */
  const currentUrl = await browser.getUrl();
  let regex = new RegExp(stringRegex);
  if (falseCase) {
    expect(currentUrl).to.not.match(
      regex,
      `Current url "${currentUrl}" match the regular expression "${regex}"`
    );
  } else {
    expect(currentUrl).to.match(
      regex,
      `Current url "${currentUrl}" does not match the regular expression "${regex}"`
    );
  }
};
