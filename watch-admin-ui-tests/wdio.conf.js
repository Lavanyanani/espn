import fs from 'fs-extra';
import { RoxasRpReporter, logReportingUrl } from '/app/dist/reporter/reporter.js';
import getEnvProperty from './custom/utils/envVariables.js';
import { domaindata } from './custom/config/domaindata.js';
import { dataReplacement } from './custom/utils/dataReplacement.js';
import { loadLoginCookies, loginCookiesPath } from './custom/utils/login.js';

let hostname = 'host.docker.internal';
let postRpResult = process.env.POST_RESULTS_TO_RP && process.env.POST_RESULTS_TO_RP === 'true';
let domain = domaindata[process.env.CSETEST_ENVIRONMENT];
let reporters = ['spec'];
let services = [];
let counter = 0;
let failureScreenshotPath;
let screenshot;

if (postRpResult) {
    reporters.push(RoxasRpReporter.reporter);
    services.push(RoxasRpReporter.service);
}

export const config = {
    path: '/wd/hub',
    runner: 'local',
    host: hostname,
    port: 4444,
    version: '',
    logLevel: 'error',
    specs: [
        './features/**/content-references.feature',
    ],
    exclude: [
        // 'path/to/excluded/files'
    ],
    screenshotPath: '/app/screenshots',
    maxInstances: 5,
    capabilities: [{
        maxInstances: 5,
        browserName: 'chrome',
        'goog:chromeOptions': {
            args: [
                '--window-size=1200,1200']
        }
    }],
    bail: 0,
    baseUrl: getEnvProperty('BASE_URL', domain.baseUrl),
    query: getEnvProperty('QUERY', domain.query),
    waitforTimeout: 20000,
    connectionRetryTimeout: 900000,
    connectionRetryCount: 3,
    reporterSyncTimeout: 20000,
    framework: 'cucumber',
    reporters: reporters,
    services: services,
    cucumberOpts: {
        backtrace: true,
        failAmbiguousDefinitions: true,
        failFast: false,
        ignoreUndefinedDefinitions: false,
        name: [],
        snippets: true,
        source: true,
        profile: [],
        require: [
            './src/support/lib/world.ts',
            './src/steps/**/*.ts',
            './custom/steps/**/*.js'
        ],
        snippetSyntax: undefined,
        strict: true,
        tagExpression: '@PENGDEV-43283',
        tagsInTitle: false,
        timeout: 130000,
    },
    mochaOpts: {
        ui: 'bdd',
        timeout: 60000
    },
    beforeScenario: async function (world, context) {
        counter++;
        screenshot = false;
        let path = browser.options.screenshotPath;
        let fullName = world.pickle.name;
        let sessionId = browser.sessionId;
        let resultDir = `${path}/${sessionId}`;
        fs.ensureDirSync(resultDir);
        failureScreenshotPath = `${resultDir}/${counter}-${fullName.replace(/"|\/|\.|:| /g, '')}.png`;
    },
    beforeFeature: async function (uri, feature) {
        console.time(uri)
        dataReplacement.loadDataFiles(uri, 'selectors');
        loadLoginCookies();
    },
    afterFeature: async function (uri) {
        console.timeEnd(uri)
    },
    beforeStep: async function (step, scenario, context) {
        await dataReplacement.replaceStepKeysValues(step, dataReplacement.getFileData);
    },
    afterStep: async function (step, scenario, result, context) {
        if (result.error) {
            await browser.saveScreenshot(failureScreenshotPath);
            screenshot = true;
            if (postRpResult) {
                await RoxasRpReporter.reporter[0].sendLog("ERROR", `${scenario.name} - ${step.text}`);
            }

        }
    },
    afterScenario: async function (world, result, context) {
        if (result.status === 'failed' && !screenshot) {
            await browser.saveScreenshot(failureScreenshotPath);
        }
        console.log(`Final URL: ${await browser.getUrl()}`);
    },
    onComplete: async function (exitCode, config, capabilities, result) {
        if (fs.existsSync(loginCookiesPath)) {
            fs.unlinkSync(loginCookiesPath);
        }
        if (postRpResult) {
            await logReportingUrl(config);
        }
    }
}
