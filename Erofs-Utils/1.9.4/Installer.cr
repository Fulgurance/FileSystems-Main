class Target < ISM::Software
    def prepare
        super

        runAutoreconfCommand(arguments: "-fiv", path: buildPath)
    end

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr --with-libzstd --disable-lz4 --disable-lzma --without-zlib --without-libdeflate --without-uuid --without-selinux --without-libcurl --without-openssl --without-libxml2 --without-json-c --without-libnl3 --without-xxhash --without-qpl",
                     path: buildPath)
    end

    def build
        super

        runMakeCommand(path: buildPath)
    end

    def prepareInstallation
        super

        runMakeCommand(arguments: "DESTDIR=#{stagedPath} install", path: buildPath)
    end
end
