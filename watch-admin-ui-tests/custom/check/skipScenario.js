import { getBucketsData } from "../utils/fetchApiEndpoints.js";


export async function validatePagesSkip(flag) {
   const pageData = await getBucketsData();
   if(flag === "more than"){
      if(pageData.page.totalPages <= 1){
         return "skipped"
      } 
   }
  if(flag === 'only'){
   if(pageData.page.totalPages > 1){
      return "skipped"
   } 
  }
}
