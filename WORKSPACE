workspace(name = "com_github_pcj_coursier")

load("//bazel_tools:repositories.bzl", "repositories")

repositories()

# ---------------------------------------------------------------
# protobuf
# ---------------------------------------------------------------

load("@com_google_protobuf//:protobuf_deps.bzl", "protobuf_deps")

protobuf_deps()

# ---------------------------------------------------------------
# scala
# ---------------------------------------------------------------

load("@io_bazel_rules_scala//scala:toolchains.bzl", "scala_register_toolchains")

scala_register_toolchains()

load("@io_bazel_rules_scala//:scala_config.bzl", "scala_config")

scala_config(
    enable_compiler_dependency_tracking = True,
    scala_version = "2.13.12",
)

load("@io_bazel_rules_scala//scala:scala.bzl", "scala_repositories")

scala_repositories(fetch_sources = True)

load("@io_bazel_rules_scala//testing:scalatest.bzl", "scalatest_repositories")

scalatest_repositories()

# ---------------------------------------------------------------
# golang
# ---------------------------------------------------------------

# gazelle:repository_macro bazel_tools/go_repositories.bzl%go_repositories

load("@io_bazel_rules_go//go:deps.bzl", "go_register_toolchains", "go_rules_dependencies")

go_rules_dependencies()

go_register_toolchains(go_version = "1.20.12")

load("//bazel_tools:go_repositories.bzl", "go_repositories")

go_repositories()

# ---------------------------------------------------------------
# gazelle
# ---------------------------------------------------------------

load("@bazel_gazelle//:deps.bzl", "gazelle_dependencies")

gazelle_dependencies()

# ---------------------------------------------------------------
# stackb/rules_proto
# ---------------------------------------------------------------

register_toolchains("@build_stack_rules_proto//toolchain:standard")

load("@build_stack_rules_proto//:go_deps.bzl", "gazelle_protobuf_extension_go_deps")

gazelle_protobuf_extension_go_deps()

load("@build_stack_rules_proto//deps:go_core_deps.bzl", "go_core_deps")

go_core_deps()

# ---------------------------------------------------------------
# build_stack_scala_gazelle
# ---------------------------------------------------------------

load("@build_stack_scala_gazelle//:workspace_deps.bzl", "language_scala_deps")

language_scala_deps()

load("@build_stack_scala_gazelle//:go_repos.bzl", "gazelle_extension_deps", build_stack_scala_gazelle_gazelle_go_repositories = "go_repositories")

build_stack_scala_gazelle_gazelle_go_repositories()

gazelle_extension_deps()

# ---------------------------------------------------------------
# contrib_rules_jvm
# ---------------------------------------------------------------

load("@contrib_rules_jvm//:repositories.bzl", "contrib_rules_jvm_deps", "contrib_rules_jvm_gazelle_deps")

contrib_rules_jvm_deps()

contrib_rules_jvm_gazelle_deps()

load("@contrib_rules_jvm//:setup.bzl", "contrib_rules_jvm_setup")

contrib_rules_jvm_setup()

load("@contrib_rules_jvm//:gazelle_setup.bzl", "contrib_rules_jvm_gazelle_setup")

contrib_rules_jvm_gazelle_setup()

# ---------------------------------------------------------------
# maven
# ---------------------------------------------------------------

load("@rules_jvm_external//:defs.bzl", "maven_install")

# We need to define a set of dependencies for maven_google_java_format
# otherwise it fails becuase of some weird wrong guava dependencies.
maven_install(
    name = "maven_google_java_format",
    artifacts = [
        "com.google.googlejavaformat:google-java-format:1.9",
    ],
    fetch_sources = True,
    repositories = [
        "https://omnistac.jfrog.io/artifactory/libs-release/",
    ],
    use_credentials_from_home_netrc_file = True,
)

maven_install(
    name = "maven",
    artifacts = [
        "com.lihaoyi:mill-contrib-bloop_2.13:0.11.7",
        "org.jsoup:jsoup:1.17.2",
        "com.eed3si9n.jarjarabrams:jarjar-abrams-core_2.13:1.9.0",
        "io.github.alexarchambault:data-class_2.13:0.2.6",
        "dev.dirs:directories:26",
    ],
    fetch_javadoc = False,
    fetch_sources = False,
    generate_compat_repositories = True,
    maven_install_json = "//:maven_install.json",
    repositories = [
        "https://repo.maven.apache.org/maven2/",
    ],
    use_credentials_from_home_netrc_file = False,
    version_conflict_policy = "pinned",
)

load("@maven//:compat.bzl", "compat_repositories")

compat_repositories()

# This is generate the maven_install.json lock file update target
load("@maven//:defs.bzl", "pinned_maven_install")

pinned_maven_install()
