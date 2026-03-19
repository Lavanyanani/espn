import { expect } from "chai";
import { getElements } from "./locateElements.js";
import { getElementsFromPackageEntitlementFromAPI } from "../utils/fetchApiEndpoints.js";
/**
 * Check if a list of element's text matches regular expression string
 * @param {string} selector - css/xpath selector
 */
export async function matchEntitlementElementsAgainstRegularExpressionString(
  selector
) {
  const data = await getElementsFromPackageEntitlementFromAPI();

  const elementsCount = data.length;

  let expectedArray = [];
  expectedArray = ["Default"];
  for (let i = 0; i < elementsCount; i++) {
    let value = await data[i].name;
    let entitledText = value.concat(" entitled");
    let notentitledText = value.concat(" not entitled");
    await expectedArray.push(entitledText);
    await expectedArray.push(notentitledText);
  }

  var joinedString = expectedArray.join("|");

  const actualList = await $$(selector);

  let regex = new RegExp(joinedString);

  for (const el of actualList) {
    let text = await el.getText();
    expect(
      text.match(regex),
      `Element "${text}" doesn't match any item in "${actualList}"`
    );
  }
}
