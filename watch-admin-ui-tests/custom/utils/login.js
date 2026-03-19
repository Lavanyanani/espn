import fs from 'fs-extra';
import { domaindata } from '../config/domaindata.js';

const userInput = '#login-username';
const passwordInput = '#login-password';
const logInNext = '#login-next';
const submitButton = '#login-submit';
const env = process.env.CSETEST_ENVIRONMENT ?? 'qa';

export const loginCookiesPath = '/app/custom/config/loginCookies.json';

/**
 * Gets a users object from a json if the path is valid, otherwise decodes (base64) a USERS_DATA environment
 * variable and uses it as user object (must be on json format)
 * @param {string} filePath the path to a local, personal file.
 * @return {Object} a user object.
 */
export function getTestUsersData(filePath) {
    if (filePath && fs.existsSync(filePath)) {
        return JSON.parse(fs.readFileSync(filePath, 'utf8').toString('binary'));
    } else {
        if (!process.env.USERS_DATA) {
            throw new Error(`no file on ${filePath} and USERS_DATA: '${process.env.USERS_DATA}'.`);
        }
        return JSON.parse(`${Buffer.from(process.env.USERS_DATA, 'base64').toString('binary')}`);
    }
}

async function mockWatchPage() {
    let mock = await browser.mock(domaindata[env].baseUrl, 'get');

    mock.respondOnce('<html><head><title>WatchESPN Admin</title><base href="/"></head><body><admin-navigation></admin-navigation></body></html>', {
        statusCode: 200,
        fetchResponse: false,
        headers: { "content-type": "text/html;charset=UTF-8" }
    });
}

async function saveCookies() {
    fs.writeFileSync(loginCookiesPath, JSON.stringify(browser.loginCookies ?? await browser.getCookies()));
}

export function loadLoginCookies() {
    if (!browser.loginCookies) {
        browser.loginCookies = {};
    }
    if (fs.existsSync(loginCookiesPath)) {
        browser.loginCookies = JSON.parse(fs.readFileSync(loginCookiesPath, 'utf8').toString('binary'));
    }
}

export async function setMyIDCookies(userData) {
    if (!(await browser.getUrl()).includes(domaindata[env].baseUrl)) {
        await mockWatchPage();
        await browser.url(domaindata[env].baseUrl);
    }
    await browser.setCookies(browser.loginCookies[userData.email]);
    await browser.refresh();
}

/**
 * Sets the user and password inputs with the data provided and submit form
 * @param {Object} userData data for the login
 * @return {undefined}
 */
const setUserAndPassAndSubmit = async (userData) => {
    let user = await $(userInput);

    await user.waitForEnabled({ timeoutMsg: 'User input was not enabled' });
    await user.click();
    await user.setValue(userData.email);
    await $(logInNext).click();
    let pass = await $(passwordInput);

    await pass.waitForEnabled({ timeoutMsg: 'Password input was not enabled' });
    await pass.setValue(userData.password);
    let submit = await $(submitButton);

    await submit.click();
    await submit.waitForDisplayed({
        timeout: 40000,
        reverse: true,
        timeoutMsg: 'The login button still visible'
    });
};
/**
 * If MyID session cookies are not set navigates to the watch page and completes the login form
 * @param {Object} userData
 * @returns {undefined} 
 */
export async function login(userData) {
    let actualJSession = (await browser.getCookies(['JSESSIONID']))?.[0]?.value;

    if (!actualJSession || browser.user.email !== userData.email) {
        if (!browser.options.hostname.includes('esg') && browser.loginCookies[userData.email]) {
            await setMyIDCookies(userData);
        } else {
            if (actualJSession) {
                await browser.deleteCookies();
            }
            await browser.url(domaindata[env].baseUrl);
            await browser.pause(500)
            await setUserAndPassAndSubmit(userData);
            await browser.waitUntil(async () => {
                return (await browser.getCookies(['JSESSIONID'])).length > 0;
            }, {
                timeout: 60000,
                timeoutMsg: `${browser.sessionId} Didn't get a logged in`
            });
            if (!browser.loginCookies[userData.email]) {
                browser.loginCookies[userData.email] = await browser.getCookies();
                saveCookies();
            }
        }
        browser.user = userData;
    }
}
