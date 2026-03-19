import { Given } from '@cucumber/cucumber'
import { openWatchPage } from "../actions/watchNavigation.js";
import { getTestUsersData, login } from "../utils/login.js";

const userData = getTestUsersData('/app/custom/config/user.json');

Given(
    'I am logged in with user {string}', async userKey => {
        await login(userData[userKey]);
    });

Given(/^I open the watch site( with path "([^"]*)")?( waiting for "([^"]*)")?(, refreshing the page)?$/, openWatchPage);
