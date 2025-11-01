class AppConstant {
  static const String hiveBoxName = "setting";

  static const String apiAuthorization =
      "eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI0OGY0NTc0YTFiOTBkMTVmY2E2ZTQ4Y2NhMzEyNjY1NCIsIm5iZiI6MTY5NDMzNTA5NC43ODU5OTk4LCJzdWIiOiI2NGZkODA3NjY2NDY5YTAwYzY3Yjk1MWIiLCJzY29wZXMiOlsiYXBpX3JlYWQiXSwidmVyc2lvbiI6MX0.lTVc0FeggHAh0tvZU8XuNTw5uofNMtewxvKEY8BohAU";
  static const String _apiKey = "48f4574a1b90d15fca6e48cca3126654";

  static String baseUrl(String page) =>
      "https://api.themoviedb.org/3/movie/popular?language=en-US&page=$page&api_key=$_apiKey";
}
