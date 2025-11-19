import 'package:ecommerce/core/constant/routes.dart';
import 'package:ecommerce/core/middleware/mymiddleware.dart';
import 'package:ecommerce/view/address/add.dart';
import 'package:ecommerce/view/address/adddetails.dart';
import 'package:ecommerce/view/address/view.dart';
import 'package:ecommerce/view/screnn/auth/forgetpassword/forgetpassword.dart';
import 'package:ecommerce/view/screnn/auth/forgetpassword/resetpassword.dart';
import 'package:ecommerce/view/screnn/auth/signup.dart';
import 'package:ecommerce/view/screnn/auth/forgetpassword/success_resetpassword.dart';
import 'package:ecommerce/view/screnn/auth/success_signup.dart';
import 'package:ecommerce/view/screnn/auth/forgetpassword/verifycode.dart';
import 'package:ecommerce/view/screnn/auth/verifycodesignup.dart';
import 'package:ecommerce/view/screnn/cart.dart';
import 'package:ecommerce/view/screnn/checkout.dart';
import 'package:ecommerce/view/screnn/homescrenn.dart';
import 'package:ecommerce/view/screnn/items.dart';
import 'package:ecommerce/view/screnn/language.dart';
import 'package:ecommerce/view/screnn/myfavroite.dart';
import 'package:ecommerce/view/screnn/onboarding.dart';
import 'package:ecommerce/view/screnn/auth/login.dart';
import 'package:ecommerce/view/screnn/productdetails.dart';
import 'package:ecommerce/view/screnn/settings.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

List<GetPage<dynamic>>? routes = [
  GetPage(
    name: "/",
    page: () => const Language(),
    middlewares: [MyMiddleware()],
  ),
  //GetPage(name: "/", page: () => Cart()),
  // OnBoarding
  GetPage(name: AppRoute.onBoarding, page: () => const OnBoarding()),
  GetPage(
    name: AppRoute.verifyCodeSignup,
    page: () => const VerifyCodeSingUp(),
  ),
  // Auth
  GetPage(name: AppRoute.login, page: () => const Login()),
  GetPage(name: AppRoute.signup, page: () => const SignUp()),
  GetPage(name: AppRoute.forgetPassword, page: () => const ForgetPassword()),
  GetPage(name: AppRoute.verifyCode, page: () => const VerfiyCode()),
  GetPage(name: AppRoute.resetPassword, page: () => const ResetPassword()),
  GetPage(name: AppRoute.successSignup, page: () => const SuccessSignUp()),
  GetPage(
    name: AppRoute.successResetPassword,
    page: () => const SuccessResetPassword(),
  ),
  //Home
  GetPage(name: AppRoute.homepage, page: () => const HomeScrenn()),
  GetPage(name: AppRoute.items, page: () => const Items()),
  GetPage(name: AppRoute.productdetails, page: () => const ProductDetails()),
  GetPage(name: AppRoute.myfavroite, page: () => const Myfavroite()),
  //Setting
  GetPage(name: AppRoute.setting, page: () => const Settings()),
  GetPage(name: AppRoute.addressview, page: () => const AddressView()),
  GetPage(name: AppRoute.addressadd, page: () => const AddressAdd()),
  //Cart
  GetPage(name: AppRoute.cart, page: () => const Cart()),
  GetPage(
    name: AppRoute.addressAdddetails,
    page: () => const AddressAdddetails(),
  ),
  // Checkout
  GetPage(name: AppRoute.checkout, page: () => const Checkout()),
];
