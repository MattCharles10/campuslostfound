pluginManagement {
    def flutterSdkPath = new File(properties.getProperty('flutter.sdk'))
    if (!flutterSdkPath.exists()) {
        throw new Exception("Flutter SDK not found. Define location with flutter.sdk in the local.properties file.")
    }
    includeBuild("${flutterSdkPath}/packages/flutter_tools/gradle")
}

include ':app'