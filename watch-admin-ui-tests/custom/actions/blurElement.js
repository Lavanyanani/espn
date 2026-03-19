/**
 * The blur event occurs when an element loses focus. The blur() method triggers the blur event, or attaches a function to run when a blur event occurs.
 */
export async function blurElement(elementSelector) {
  await browser.execute((selector) => {
    document.querySelector(selector).blur();
  }, elementSelector)
}
