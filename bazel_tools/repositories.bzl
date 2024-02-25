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

    # Release: v0.44.2
    # TargetCommitish: release-0.44
    # Date: 2024-01-03 19:15:36 +0000 UTC
    # URL: https://github.com/bazelbuild/rules_go/releases/tag/v0.44.2
    # Size: 1679185 (1.7 MB)
    http_archive(
        name = "io_bazel_rules_go",
        sha256 = "292811518be8385b79b8c8a396b0fbfd03f54f947ffd439e01fcb94097305ee3",
        strip_prefix = "rules_go-0.44.2",
        urls = ["https://github.com/bazelbuild/rules_go/archive/v0.44.2.tar.gz"],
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

    # # Branch: master
    # # Commit: a7c3919394ce730ed57ec8c9dfa189b2be859272
    # # Date: 2024-02-23 17:23:48 +0000 UTC
    # # URL: https://github.com/bazelbuild/bazel-gazelle/commit/a7c3919394ce730ed57ec8c9dfa189b2be859272
    # #
    # # add new std_packages from go 1.22 (#1740)
    # # Size: 1784586 (1.8 MB)
    # http_archive(
    #     name = "bazel_gazelle",
    #     sha256 = "4771bbdb921f61ebb02b46bbf33ed23c3b63ee8ef64cd20fe73a546bc83cbf4e",
    #     strip_prefix = "bazel-gazelle-a7c3919394ce730ed57ec8c9dfa189b2be859272",
    #     urls = ["https://github.com/bazelbuild/bazel-gazelle/archive/a7c3919394ce730ed57ec8c9dfa189b2be859272.tar.gz"],
    # )

    # Release: v0.34.0
    # TargetCommitish: master
    # Date: 2023-11-08 07:42:30 +0000 UTC
    # URL: https://github.com/bazelbuild/bazel-gazelle/releases/tag/v0.34.0
    # Size: 1769696 (1.8 MB)
    http_archive(
        name = "bazel_gazelle",
        sha256 = "775202071b874bbdefeea0c775856b5fb0409ceb193d25b11c4c543cff5674a3",
        strip_prefix = "bazel-gazelle-0.34.0",
        urls = ["https://github.com/bazelbuild/bazel-gazelle/archive/v0.34.0.tar.gz"],
    )

    # # Branch: master
    # # Commit: 2d1002926dd160e4c787c1b7ecc60fb7d39b97dc
    # # Date: 2022-11-14 04:43:02 +0000 UTC
    # # URL: https://github.com/bazelbuild/bazel-gazelle/commit/2d1002926dd160e4c787c1b7ecc60fb7d39b97dc
    # #
    # # fix updateStmt makeslice panic (#1371)
    # # Size: 1859745 (1.9 MB)
    # http_archive(
    #     name = "bazel_gazelle",
    #     patch_args = ["-p1"],
    #     patches = [
    #         "@build_stack_scala_gazelle//third_party/bazelbuild/bazel-gazelle:pr-1394.patch",
    #     ],
    #     sha256 = "5ebc984c7be67a317175a9527ea1fb027c67f0b57bb0c990bac348186195f1ba",
    #     strip_prefix = "bazel-gazelle-2d1002926dd160e4c787c1b7ecc60fb7d39b97dc",
    #     urls = ["https://github.com/bazelbuild/bazel-gazelle/archive/2d1002926dd160e4c787c1b7ecc60fb7d39b97dc.tar.gz"],
    # )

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

    # Release: v6.4.0
    # TargetCommitish: master
    # Date: 2023-11-03 20:59:21 +0000 UTC
    # URL: https://github.com/bazelbuild/buildtools/releases/tag/v6.4.0
    # Size: 328130 (328 kB)
    http_archive(
        name = "com_github_bazelbuild_buildtools",
        sha256 = "05c3c3602d25aeda1e9dbc91d3b66e624c1f9fdadf273e5480b489e744ca7269",
        strip_prefix = "buildtools-6.4.0",
        urls = ["https://github.com/bazelbuild/buildtools/archive/v6.4.0.tar.gz"],
    )
    # # Branch: master
    # # Commit: 00b6eb9152e197edf796d36e293226d33fc3237f
    # # Date: 2022-03-09 17:05:18 +0000 UTC
    # # URL: https://github.com/bazelbuild/buildtools/commit/00b6eb9152e197edf796d36e293226d33fc3237f
    # #
    # # [buildifier] Add warning and fix for cfg = "host" (#1053)
    # # Size: 304054 (304 kB)
    # http_archive(
    #     name = "com_github_bazelbuild_buildtools",
    #     sha256 = "4bf2c0897f81a5122a4dab785bdb1eb765636998f588925c3a3359d62882749a",
    #     strip_prefix = "buildtools-00b6eb9152e197edf796d36e293226d33fc3237f",
    #     urls = ["https://github.com/bazelbuild/buildtools/archive/00b6eb9152e197edf796d36e293226d33fc3237f.tar.gz"],
    # )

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

    # Release: 6.5.2
    # TargetCommitish: release-6.x
    # Date: 2023-11-22 07:53:01 +0000 UTC
    # URL: https://github.com/bazelbuild/rules_java/releases/tag/6.5.2
    # Size: 27738 (28 kB)
    http_archive(
        name = "rules_java",
        sha256 = "a3ca7b56e25616c29f13e5b941e1ef6528fec5cf18ab2b36abc92c7238ff6b27",
        strip_prefix = "rules_java-6.5.2",
        urls = ["https://github.com/bazelbuild/rules_java/archive/6.5.2.tar.gz"],
    )
