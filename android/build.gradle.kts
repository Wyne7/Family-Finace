allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// AGP 8+ requires `namespace` on every Android library. Older plugins (e.g.
// isar_flutter_libs 3.1.0+1) omit it. Set it from the plugin's Gradle `group`
// (matches AndroidManifest package), without importing AGP types in this script.
subprojects {
    afterEvaluate {
        if (!plugins.hasPlugin("com.android.library")) return@afterEvaluate
        val androidExt = extensions.findByName("android") ?: return@afterEvaluate
        val getNs = androidExt.javaClass.methods.find { it.name == "getNamespace" }
        val current = getNs?.invoke(androidExt) as? String
        if (!current.isNullOrBlank()) return@afterEvaluate
        val setNs = androidExt.javaClass.methods.find { it.name == "setNamespace" } ?: return@afterEvaluate
        val g = project.group.toString()
        val value = when {
            g.isNotBlank() -> g
            project.path.contains("isar_flutter_libs") -> "dev.isar.isar_flutter_libs"
            else -> return@afterEvaluate
        }
        setNs.invoke(androidExt, value)
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
