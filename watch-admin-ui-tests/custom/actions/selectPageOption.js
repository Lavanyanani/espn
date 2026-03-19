const loadingIcon = ".spinner";

export async function selectPageOption(menuLabel, submenuLabel) {
    await $(loadingIcon).waitForDisplayed({ reverse: true });
    const hamburgerMenu = await $(".menu .mat-icon");
    await hamburgerMenu.click();

    const menuLabels = await $$(".list-item .menu-label");

    let matchingMenu = await menuLabels.find(async label => await label.getText() === menuLabel);
    if (matchingMenu) {
        await matchingMenu.waitForDisplayed();
        await matchingMenu.click();
        const submenuLabels = await $$("#submenu li");
        let matchingSubmenu = await submenuLabels.find(async label => await label.getText() === submenuLabel);
        if (matchingSubmenu) {
            await matchingSubmenu.waitForDisplayed();
            await matchingSubmenu.click();

            await browser.pause(2000);
            await hamburgerMenu.click();
            await matchingMenu.waitForDisplayed({ reverse: true });
            try {
                await $(loadingIcon).waitForDisplayed({ timeout: 2000 });
                await $(loadingIcon).waitForDisplayed({ timeout: 2000, reverse: true });
            } catch (error) { }
        } else {
            console.log("submenu wasn't found with the given selector");
        }
    } else {
        console.log("menu wasn't found with the given selector");
    }
}
