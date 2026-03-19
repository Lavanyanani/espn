export async function completeInput(selector, value) {
    const input = await $(selector);

    await input.waitForEnabled();
    await input.clearValue();
    if (!value) {

        return;
    }
    for (let i = 0; i < value.length; i++) {
        const letter = value.charAt(i);

        await browser.pause(500)
        await $(selector).addValue(letter);
    }
};
