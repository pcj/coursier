load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")

SCALA_GAZELLE_VERSION = "2e562eae2bcbf18f26f3d3ca2414e7d1970ed175"
SKYLIB_VERSION = "1.2.1"

def repositories():
    # Branch: master
    # Commit: d94ee55a9e75e9449b9cbd171e6a2f2f02238671
    # Date: 2023-10-04 12:00:00 +0000 UTC
    # URL: https://github.com/bazelbuild/rules_scala/commit/d94ee55a9e75e9449b9cbd171e6a2f2f02238671
    #
    # JacocoRunner script: update for Bazel 6.0+ (#1516)
    #
    # Size: 678431 (663 kB)
    http_archive(
        name = "io_bazel_rules_scala",
        sha256 = "ae4e74b6c696f40544cafb06b26bf4e601f83a0f29fb6500f0275c988f8cfe40",
        strip_prefix = "rules_scala-6.2.0",
        url = "https://github.com/bazelbuild/rules_scala/releases/download/v6.2.0/rules_scala-v6.2.0.tar.gz",
    )

    # Commit: 2d492e48cd9a85c0e8cfa92d776b25bbf28aa9b1
    # Date: 2022-10-24 17:41:05 +0000 UTC
    # URL: https://github.com/bazelbuild/rules_jvm_external/commit/2d492e48cd9a85c0e8cfa92d776b25bbf28aa9b1
    #
    # feature: add coursier --credentials from home netrc (#778)
    # Size: 3914934 (3.9 MB)
    http_archive(
        name = "rules_jvm_external",
        sha256 = "e7fab295f81304657a086f422c9f6c86944b1c0227b9e74e33ccf614bce6cff2",
        strip_prefix = "rules_jvm_external-2d492e48cd9a85c0e8cfa92d776b25bbf28aa9b1",
        urls = ["https://github.com/bazelbuild/rules_jvm_external/archive/2d492e48cd9a85c0e8cfa92d776b25bbf28aa9b1.tar.gz"],
    )

    # Release: v0.40.1
    # TargetCommitish: v0.40.1
    # URL: https://github.com/bazelbuild/rules_go/releases/tag/v0.40.1
    http_archive(
        name = "io_bazel_rules_go",
        sha256 = "51dc53293afe317d2696d4d6433a4c33feedb7748a9e352072e2ec3c0dafd2c6",
        urls = [
            "https://mirror.bazel.build/github.com/bazelbuild/rules_go/releases/download/v0.40.1/rules_go-v0.40.1.zip",
            "https://github.com/bazelbuild/rules_go/releases/download/v0.40.1/rules_go-v0.40.1.zip",
        ],
    )

    # Branch: master
    # Commit: 2e562eae2bcbf18f26f3d3ca2414e7d1970ed175
    # Date: 2023-12-18 05:38:49 +0000 UTC
    # URL: https://github.com/stackb/scala-gazelle/commit/2e562eae2bcbf18f26f3d3ca2414e7d1970ed175
    #
    # Remove possible sources of non-determinism (#113)
    #
    # Size: 163817 (164 kB)
    # http_archive(
    #     name = "build_stack_scala_gazelle",
    #     sha256 = "804cb4b25841f560ddc30d6e1f740f762cb5a6e36562c25d9426fcbf8051f25d",
    #     strip_prefix = "scala-gazelle-%s" % SCALA_GAZELLE_VERSION,
    #     urls = ["https://github.com/stackb/scala-gazelle/archive/%s.tar.gz" % SCALA_GAZELLE_VERSION],
    # )
    native.local_repository(
        name = "build_stack_scala_gazelle",
        path = "/Users/pcj/go/src/github.com/stackb/scala-gazelle",
    )

    http_archive(
        name = "build_stack_rules_proto",
        sha256 = "4fa7ab2c46b777d63e609ecdc5343aceabe8daef4654e740f07a05c18668e172",
        strip_prefix = "rules_proto-52fcb49627defce77f8a18ea837ed1fb3b165951",
        urls = ["https://github.com/stackb/rules_proto/archive/52fcb49627defce77f8a18ea837ed1fb3b165951.tar.gz"],
    )

    # Branch: master
    # Commit: 2d1002926dd160e4c787c1b7ecc60fb7d39b97dc
    # Date: 2022-11-14 04:43:02 +0000 UTC
    # URL: https://github.com/bazelbuild/bazel-gazelle/commit/2d1002926dd160e4c787c1b7ecc60fb7d39b97dc
    #
    # fix updateStmt makeslice panic (#1371)
    # Size: 1859745 (1.9 MB)
    http_archive(
        name = "bazel_gazelle",
        patch_args = ["-p1"],
        patches = [
            "@build_stack_scala_gazelle//third_party/bazelbuild/bazel-gazelle:pr-1394.patch",
        ],
        sha256 = "5ebc984c7be67a317175a9527ea1fb027c67f0b57bb0c990bac348186195f1ba",
        strip_prefix = "bazel-gazelle-2d1002926dd160e4c787c1b7ecc60fb7d39b97dc",
        urls = ["https://github.com/bazelbuild/bazel-gazelle/archive/2d1002926dd160e4c787c1b7ecc60fb7d39b97dc.tar.gz"],
    )

    # Release: 1.2.1
    # TargetCommitish: main
    # Date: 2022-03-10 16:31:05 +0000 UTC
    # URL: https://github.com/bazelbuild/bazel-skylib/releases/tag/1.2.1
    # Size: 96447 (96 kB)
    http_archive(
        name = "bazel_skylib",
        sha256 = "f7be3474d42aae265405a592bb7da8e171919d74c16f082a5457840f06054728",
        type = "tar.gz",
        urls = [
            "https://mirror.bazel.build/github.com/bazelbuild/bazel-skylib/releases/download/{}/bazel-skylib-{}.tar.gz".format(SKYLIB_VERSION, SKYLIB_VERSION),
            "https://github.com/bazelbuild/bazel-skylib/releases/download/{}/bazel-skylib-{}.tar.gz".format(SKYLIB_VERSION, SKYLIB_VERSION),
        ],
    )

    # Release: 0.2.0
    # TargetCommitish: master
    # Date: 2021-03-31 04:32:44 +0000 UTC
    # URL: https://github.com/bazelbuild/rules_python/releases/tag/0.2.0
    # Size: 2570479 (2.6 MB)
    http_archive(
        name = "rules_python",
        sha256 = "778197e26c5fbeb07ac2a2c5ae405b30f6cb7ad1f5510ea6fdac03bded96cc6f",
        url = "https://github.com/bazelbuild/rules_python/releases/download/0.2.0/rules_python-0.2.0.tar.gz",
    )

    # Branch: master
    # Commit: 00b6eb9152e197edf796d36e293226d33fc3237f
    # Date: 2022-03-09 17:05:18 +0000 UTC
    # URL: https://github.com/bazelbuild/buildtools/commit/00b6eb9152e197edf796d36e293226d33fc3237f
    #
    # [buildifier] Add warning and fix for cfg = "host" (#1053)
    # Size: 304054 (304 kB)
    http_archive(
        name = "com_github_bazelbuild_buildtools",
        sha256 = "4bf2c0897f81a5122a4dab785bdb1eb765636998f588925c3a3359d62882749a",
        strip_prefix = "buildtools-00b6eb9152e197edf796d36e293226d33fc3237f",
        urls = ["https://github.com/bazelbuild/buildtools/archive/00b6eb9152e197edf796d36e293226d33fc3237f.tar.gz"],
    )

    http_archive(
        name = "com_google_protobuf",
        sha256 = "bf0e5070b4b99240183b29df78155eee335885e53a8af8683964579c214ad301",
        strip_prefix = "protobuf-3.14.0",
        urls = ["https://github.com/protocolbuffers/protobuf/archive/v3.14.0.zip"],
    )

    # Release: v0.24.0
    # TargetCommitish: main
    # Date: 2024-01-25 16:30:35 +0000 UTC
    # URL: https://github.com/bazel-contrib/rules_jvm/releases/tag/v0.24.0
    # Size: 337317 (337 kB)
    http_archive(
        name = "contrib_rules_jvm",
        sha256 = "2412e22bc1eb9d3a5eae15180f304140f1aad3f8184dbd99c845fafde0964559",
        strip_prefix = "rules_jvm-0.24.0",
        urls = ["https://github.com/bazel-contrib/rules_jvm/archive/v0.24.0.tar.gz"],
    )
