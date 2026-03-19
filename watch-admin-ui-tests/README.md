# watch-admin-ui-tests
The Project for Watch Admin


## Features
- e2e Testing for Watch Admin
- Integrates Roxas


## Pre-requisites
1. Docker (v17 or higher)
2. Docker-Compose (v3.2 or higher)
3. Authenticate with [Quay](containerregistry.disney.com)

# How to write a test

Tests are written in [Gherkin syntax](https://cucumber.io/docs/reference)
that means that you write down what's supposed to happen in a human readable English-based format. All test files are located in
`./features/*` and have the file ending `.feature`. You will already find some test files in that
directory. They should demonstrate how tests should look like. Just create a new file and write your first
test.

__myFirstTest.feature__
```gherkin
Feature:
    In order to keep my product stable
    As a developer or product manager
    I want to make sure that everything works as expected

Scenario: Check title of website after search
    Given I open the url "http://google.com"
    When I set "WebdriverIO" to the inputfield "#lst-ib"
    And I press "Enter"
    Then I expect that the title is "WebdriverIO - Google Search"

Scenario: Another test
    Given ...

```

This test opens the browser and navigates the user to google.com to check if the title contains the search
query after doing a search. As you can see, it is pretty simple and understandable for everyone.

# How to run a test with Docker

## Running Locally

You can run locally and use the `docker-compose.yml` file:

1. Generate AWS session token by running: `aws sts --profile {PROFILE} get-session-token`
2. Update your `~/.aws/credentials` file to include generated tokens: `aws_access_key_id`, `aws_secret_access_key`, `aws_session_token`
3. Set `AWS_PROFILE= {PROFILE}`, where `{PROFILE}` is the profile that contains the session token
4. Update the source of `.aws` in the  `docker-compose.yml` to the location of your local `.aws` directory
5. Set all other required parameters by using `export ${paramName}=paramValue`
6. Run `docker-compose -f docker-compose.yml up --abort-on-container-exit`

### How to run using build-scripts

1. `cd build-scripts`
2. execute esg script `./localrun-esg.sh` or locally with selenium stand-alone `./localrun.sh`

## Custom `wdio.conf` and feature files

Refer to https://code.espn.com/cse-test/roxas#just-mount-in-your-feature-files


# Parameters
| Parameter Name | Description/Example | Required |
| --- | --- | --- |
| AWS_PROFILE | The profile with aws credentials for pushing to S3 | Yes |
| SAUCE_USERNAME | The username for saucelabs | Yes (if running via saucelabs) |
| SAUCE_ACCESS_KEY | The access key for saucelabs | Yes (if running via saucelabs) |
| TEST_RESULTS_SERVICE_API_URL | http://trs.geo.hosted.espnsb.com | Yes (if reporting) |
| TEST_RESULTS_SERVICE_API_PORT | 80 | Yes (if reporting) |
| POST_RESULTS_TO_TRS | true/false | Yes (if reporting) |
| BUILD_NUMBER | The number of the build | Yes (if reporting) |
| CSETEST_PRODUCT | watchweb | Yes (if reporting) |
| CSETEST_DEVICE | desktop| No |
| CSETEST_TEST_TYPE | integration | No |
| CSETEST_PLATFORM | web | No |
| CSETEST_BROWSER | chrome | No |
| CSETEST_BROWSER_VERSION | browser version | No |
| CSETEST_OS | OS in test | No |
| CSETEST_OS_VERSION | OS version | No |
| CSETEST_BROWSER_RESOLUTION | browser resolution | No |
| CSETEST_EDITION | en | No |
| CSETEST_ENVIRONMENT | used to select Valkyrie keys, user and domain configuration | Yes |
| AUTHZ_SECRET | used to bypass oneId otp and recaptcha | Yes |
| BASE_URL | if set overrides the base url from domain data | No |
| QUERY | if set overrides the query parameters for navigation| No |
| CUCUMBER_TAGS | if set overrides cucumber tags| No |
| GAME_TYPE | if set selects fire game type | No |
| GAME_EDITION | if set selects fire challenge edition | No |
| GAME_STATE | if set selects the state of the challenge | No |
| CSETEST_ENVIRONMENT | sandbox | No |
| CSETEST_BUILD_URL | teamcity.corp.espn3.com | No |
| CSETEST_APP_BRANCH | app branch | No |
| USERS_DATA=${USERS_DATA}
| ESG_HOST=${ESG_HOST}
| ESG_PROTOCOL=${ESG_PROTOCOL}
| ESG_PORT=${ESG_PORT}
| ESG_USERNAME=${ESG_USERNAME}
| ESG_ACCESS_KEY=${ESG_ACCESS_KEY}
| MAX_INSTANCES=${MAX_INSTANCES}
