
class ApiConstant{
  static const baseUrl = 'https://restrobackend-production.up.railway.app/api';

  static const signup = '/registerUser';
  static const login = '/loginUser';
  static const forgetPassword = '/resetPassword';

  // products
  static const getAllProducts = '/getAllProducts';
  static const addProduct = '/addProducts';
  static const editProduct = '/updateProduct/';
  static const deleteProduct = '/deleteProduct/';

  // category
  static const addCategory = '/addcategory';
  static const getCategory = '/getAllcategory';
  static const deleteCategory = '/deleteCategory/';
  static const updateCategory = '/updateCategory/';

  // order
  static const addOrder = '/createOrder';
  static const getOrder = '/getOrders';
  static const updateOrder = '/updateOrder/';
  static const updateStatus = '/check-InOrders/';

  //tables
  static const createTable = '/createTable';
  static const getTable = '/getTables';


}