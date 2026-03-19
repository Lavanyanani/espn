/**
 * Attempts to read a process.env Variable, by name, if truthy returns the value, if falsey returns
 * the given fallback value
 * @param name name of the environment variable
 * @param fallbackValue a fallback value (would be null if called without this one)
 * @returns {string/JSON string} the value of the env variable or the fallback if it was falsey
 */
export default (name, fallbackValue) => {
	if (!process.env[name]) {
		process.env[name] = typeof fallbackValue === 'string' ? fallbackValue : JSON.stringify(fallbackValue);
	}
	return process.env[name];
}
