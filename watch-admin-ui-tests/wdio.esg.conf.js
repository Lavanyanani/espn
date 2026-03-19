
import { config as wdioConfig } from './wdio.conf.js'
import getEnvProperty from './custom/utils/envVariables.js';

let screenResolution = (getEnvProperty("CSETEST_BROWSER_RESOLUTION", "1920,1080")).replace('x', ',');

const caps = process.env.CAPABILITIES ? JSON.parse(process.env.CAPABILITIES) : {
    maxInstances: parseInt(getEnvProperty("MAX_INSTANCES", '5')),
    browserName: getEnvProperty('CSETEST_BROWSER', 'chrome'),
    browserVersion: getEnvProperty("CSETEST_BROWSER_VERSION", 'latest'),
    platformName: getEnvProperty('ESG_OS', 'linux'),
    'goog:chromeOptions': {
        args: [
            `--window-size=${screenResolution}`,
            '--headless',
            '--disable-dev-shm-usage'
        ],
    },
    'zebrunner:options': {
        "enableVNC": true,
        "enableVideo": true,
        "idleTimeout": parseInt(getEnvProperty("ESG_IDLE_TIMEOUT", "360")),
        "maxTimeout": parseInt(getEnvProperty("ESG_MAX_TIMEOUT", "600")),
        "memory": parseInt(getEnvProperty("ESG_MEMORY", "2048")),
        "cpu": parseInt(getEnvProperty("ESG_CPU", "2048"))
    }
}

const esgConfig = (config = wdioConfig) => {
    config.region = 'us';
    config.capabilities = [caps]
    config.hostname = getEnvProperty("ESG_HOST","esg.productivity.dtci.technology");
    config.protocol = getEnvProperty("ESG_PROTOCOL", "https");
    config.port = parseInt(getEnvProperty("ESG_PORT", "443"));
    config.user = getEnvProperty("ESG_USERNAME", "dmed");
    config.key = getEnvProperty("ESG_ACCESS_KEY", "");
    delete config.runner;

    return config;
};

export const config = {
    ...esgConfig(),
};
