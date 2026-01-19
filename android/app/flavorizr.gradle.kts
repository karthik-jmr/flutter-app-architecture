import com.android.build.gradle.AppExtension

val android = project.extensions.getByType(AppExtension::class.java)

android.apply {
    flavorDimensions("flavor-type")

    productFlavors {
        create("dev") {
            dimension = "flavor-type"
            applicationId = "com.example.app_architecture.dev"
            resValue(type = "string", name = "app_name", value = "App Dev")
        }
        create("staging") {
            dimension = "flavor-type"
            applicationId = "com.example.app_architecture.staging"
            resValue(type = "string", name = "app_name", value = "App Staging")
        }
        create("production") {
            dimension = "flavor-type"
            applicationId = "com.example.app_architecture"
            resValue(type = "string", name = "app_name", value = "App")
        }
    }
}