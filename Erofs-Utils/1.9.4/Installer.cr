class Target < ISM::Software
    def prepare
        super

        runAutoreconfCommand(arguments: "-fiv", path: sourcePath)
    end

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr --with-libzstd --disable-lz4 --disable-lzma --without-zlib --without-libdeflate --without-uuid --without-selinux --without-libcurl --without-openssl --without-libxml2 --without-json-c --without-libnl3 --without-xxhash --without-qpl",
                     path: inSourceBuildPath)
    end

    def build
        super

        runMakeCommand(path: inSourceBuildPath)
    end

    def prepareInstallation
        super

        runMakeCommand(arguments: "DESTDIR=#{stagedPath} install", path: inSourceBuildPath)
    end
end
