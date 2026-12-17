allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

// Plugins antigos (ex.: flutter_keyboard_visibility, compileSdk 31) falham na
// checagem de metadados do AGP, pois as dependências AndroidX exigem 34+.
// Força um compileSdk mínimo nas bibliotecas, sem mexer no pacote do pub.
subprojects {
    // afterEvaluate: o build.gradle do plugin define o compileSdk depois de
    // aplicar o plugin do Android, então só aqui o valor forçado prevalece.
    if (!state.executed) {
        afterEvaluate {
            extensions.findByType(com.android.build.gradle.LibraryExtension::class.java)?.let {
                if ((it.compileSdk ?: 0) < 36) it.compileSdk = 36
            }
        }
    }
}

subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
