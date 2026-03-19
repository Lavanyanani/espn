import { expect } from "chai";
import { getElements } from "./locateElements.js";

/**
 * Check if a list of element's text matches regular expression string
 * @param {string} selector - css/xpath selector
 * @param {string} expectedList - expected string list
 * @returns {undefined}
 */
export async function matchRegularExpressionString(selector, expectedList) {
  const newExpectedList = expectedList.split("|");
  const elementsText = await (
    await getElements(selector)
  ).map((element) => element.getText());
  elementsText.forEach((text) => {
    expect(
      newExpectedList.find((item) => text.match(new RegExp(item))),
      `Element "${text}" doesn't match any item in "${expectedList}"`
    ).to.exist;
  });
}
