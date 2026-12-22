class Target < ISM::Software

    def prepare
        @buildDirectory = true
        @buildDirectoryNames["MainBuild"] = "squashfs-tools"
        super
    end

    def build
        super

        runMakeCommand( arguments:  "INSTALL_PREFIX=\"#{stagedPath}/usr\"   \
                                GZIP_SUPPORT=#{option(name: "Gzip") ? "1" : "0"}                                      \
                                LZ4_SUPPORT=#{option(name: "Lz4") ? "1" : "0"}                                        \
                                LZMA_XZ_SUPPORT=1                                                               \
                                LZO_SUPPORT=1                                                                   \
                                XATTR_SUPPORT=1                                                                 \
                                XZ_SUPPORT=#{option(name: "Xz") ? "1" : "0"}                                          \
                                ZSTD_SUPPORT=#{option(name: "Zstd") ? "1" : "0"}",
                    path: buildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "INSTALL_PREFIX=\"#{stagedPath}/usr\" USE_PREBUILT_MANPAGES=y install",
                    path:       buildPath)
    end

end
