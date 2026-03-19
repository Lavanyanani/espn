import fetch from "node-fetch";
import { getRequestHeaders, requestData } from "./apiHelper.js";
import { domaindata } from "../config/domaindata.js";
const env = process.env.CSETEST_ENVIRONMENT;
let domain = domaindata[process.env.CSETEST_ENVIRONMENT];

export async function getElementsFromPackageEntitlementFromAPI() {
  const url =`${domain.baseUrl}admin/search?types=packages&editionId=1&tz=-0300`;

  const response = await fetch(url);
  if (!response.ok) {
    console.log(`HTTP error! Status: ${response.status}`);
  } else {
    const data = await response.json();
    return data;
  }
}

export async function getBucketsData() {
  const url = `${domain.baseUrl}data/buckets/search/findCustomByEditionId?editionId=1&projection=inline&page=0&size=40&orderBy=id,desc`;
  
  let data = await requestData(url, 'get', getRequestHeaders());
  return data;
}
