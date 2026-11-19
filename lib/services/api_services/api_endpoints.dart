class ApiEndpoints {
 //  Base Url
 static String baseUrl = "https://nimbus-api-vtoz.onrender.com/api/v1";

 // cities Url, loginUrl
 static String citiesUrl = "$baseUrl/cities?page=1&limit=8";
 static String loginUrl = "$baseUrl/auth/login";
 static String signupUrl = "$baseUrl/auth/register";
 static String regionsUrl = "$baseUrl/cities/regions";
 static String favEndpoints = "$baseUrl/favorites";




 static String getCitiesUrl(int page, int limit){
  return "$baseUrl/cities?page=$page&limit=$limit";
 }
 static String searchCitiesUrl(String searchQuery){
  return "$baseUrl/cities?search=$searchQuery";
 }

 static String getFilteredCitiesUrl(String searchText) {
  return "$baseUrl/cities?region=Asia";
 }

 static String cityDetailUrl(String cityId) {
  return "$baseUrl/cities/$cityId";
 }


 static String cityWeatherUrl(String cityId) {
  return "$baseUrl/cities/$cityId/weather";
 }

 static String cityForecastUrl(String cityId, int days) {
  return "$baseUrl/cities/$cityId/forecast?days=$days";
 }

 static String cityPlacesUrl(String cityId) {
  return "$baseUrl/cities/$cityId/places";
 }

 static String getFavoritesUrl(int page, int limit){
  return "$baseUrl/favorites?page=$page&limit=$limit";
 }
 static String getFavoritesByIdUrl(int favoriteId){
  return "$baseUrl/favorites/$favoriteId";
 }

}