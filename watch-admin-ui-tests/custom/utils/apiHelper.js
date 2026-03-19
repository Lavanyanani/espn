import fetch from 'node-fetch';

/**
 * Function to retrieve data from the given endpoint
 * @param {string} endpoint The endpoint URL
 * @param {string} headers of the request
 * @returns {undefined}
 */
export async function requestData(endpoint, method, headers) {
    return await fetch(endpoint, {
        method: `${method ?? 'get'}`,
        headers: headers ?? {},
    }).then(res => res.json());
}

/**
 * Return Headers
 * @returns {Object}
 */
export function getRequestHeaders() {
    let loginCookies = browser.loginCookies[browser.user.email];
    let header = {
        'Content-Type': 'application/json',
        'accept': 'application/json',
        'accept-language': 'en-US,en;q=0.9'
    };

    const cookieValues = loginCookies.map(obj => `${obj.name}=${obj.value}`);
    header.Cookie = cookieValues.join('; ');

    return header;
}
