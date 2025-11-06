///todo api base
const baseApiUrl = "https://student.valuxapps.com/api/";

/// todo share
String? token = '';

///todo end point
const String LOGIN = "login";
const String REGISTER = "register";
const String PRODUCTS = "products";

String PRODUCTSDETAILS(int id) {
  return "products/$id";
}
