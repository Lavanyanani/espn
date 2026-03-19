/**
* Enhances roxas navigation functions
*/
const pageLoading = '.loading';
const spinner = 'admin-spinner .spinner';
const defaultWaitElement = 'admin-navigation';

export const navigations = {
    /**
    * Checks (by casting) the given string as URL and returns the URL (as string) adding a pre-configured query
    * @param  {string} url The URL to navigate to
    * @param {object} additionalParams, if defined, appended to the configured query (from browser.options.query object)
    * overwriting the value if collides
    * @return {URL} A URL object with the configured query plus the additional arguments
    */
    appendQuery: (url, additionalParams) => {
        let ret = (new URL(url));
        let query;

        switch (typeof browser.options.query) {
            case 'string':
                query = JSON.parse(browser.options.query);
                break;
            case 'object':
                query = browser.options.query;
                break;
            default:
                query = {};
        }

        for (const [key, value] of Object.entries({ ...query, ...additionalParams })) {
            ret.searchParams.set(key, value);
        }

        return ret;
    },
    /**
    * Navigate to the given path within the baseUrl, this is specific for fantasy as fantasy.espnqa.com will not add a
    * cookie required things like to pop up a login modal
    * @param {string} path to navigate to (gets concatenated with baseUrl)
    * @param {string} force if truthy loads the url even if its the same than the current browser has
    * @param {object} additionalParams, if defined, appended to the configured query (from browser.options.query object)
    * overwriting the value if collides
    * @return {undefined}
    */
    toSiteWithPath: async (path, force, additionalParams) => {
        navigations.toUrlWithDomainQuery(`${browser.options.baseUrl}${path}`, force, additionalParams);
    },
    /**
    * Convenience method that combines a navigation to a site with path and query with a wait for an element.
    * @param {string} path to navigate to (gets concatenated with baseUrl)
    * @param {string} force if truthy loads the url even if its the same than the current browser has
    * @param {string} waitFor if truthy waits for the given element's to be displayed, if not uses the defaultWaitElement
    * @param {object} additionalParams, if defined, appended to the configured query (from browser.options.query object)
    * overwriting the value if collides
    * @return {undefined}
    */
    toSiteWithPathAndWait: async (path, force, waitFor, additionalParams) => {
        navigations.toSiteWithPath(path, force, additionalParams);
        await $(waitFor ? waitFor : defaultWaitElement).waitForDisplayed();
        await $(pageLoading).waitForDisplayed({ reverse: true });
        await $(spinner).waitForDisplayed({ reverse: true });
    },
    /**
    * Loads a URL if it does not match the current or if force is truthy, removes the query parameter 'espn' for the
    * check, and re-appends it before loading the page (if it was set)
    * @param {object} url the URL to load
    * @param {string} force if truthy loads the url even if its the same than the current browser has
    * @returns {undefined}
    */
    toUrl: async (url, force) => {
        let savedValue = url.searchParams.get('espn');
        let currentUrl = new URL(await browser.getUrl());
        url.searchParams.delete('espn');
        currentUrl.searchParams.delete('espn');

        if (force || currentUrl.href !== url.href) {
            if (savedValue) {
                url.searchParams.append('espn', savedValue);
            }
            await browser.url(url.href);
            if (await browser.isAlertOpen()) {
                await browser.acceptAlert()
            }
        }
    },
    /**
    * Navigate to the given URL, adding the query string set by configuration
    * @param {string} url the URL
    * @param {string} force if truthy loads the url even if its the same than the current browser has
    * @param {object} additionalParams, if defined, appended to the configured query (from browser.options.query object)
    * overwriting the value if collides
    * @return {undefined}
    // */
    toUrlWithDomainQuery: async (url, force, additionalParams) => {

        await navigations.toUrl(await navigations.appendQuery(url, additionalParams), force);
    }

};
