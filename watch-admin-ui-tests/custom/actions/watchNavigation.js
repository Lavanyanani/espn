import { navigations } from "./navigations.js";


export async function openWatchPage(path, elementToWaitFor, force) {
    await navigations.toSiteWithPathAndWait(path ?? '', force, elementToWaitFor, null)
}
