import { expect } from "chai";
/**
 * Waits until the text of the element is not empty
 * @param {string} selector - CSS or XPath selector of the element
 */
export async function waitForTextToBeNotEmpty(selector) {
    await browser.waitUntil(
      async () => {
        const text = await $(selector).getText();
        return text.trim() !== '';
      },
    );
  }
