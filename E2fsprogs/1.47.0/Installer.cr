class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super
    end

    def configure
        super

        runConfigureCommand(arguments:  "--prefix=/usr      \
                                    --sysconfdir=/etc   \
                                    --enable-elf-shlibs \
                                    --disable-libblkid  \
                                    --disable-libuuid   \
                                    --disable-uuidd     \
                                    --disable-fsck",
                        path:       buildPath)
    end

    def build
        super

        runMakeCommand(path: buildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath)

        runGunzipCommand(   arguments:  "libext2fs.info.gz",
                            path:       "#{stagedPath}/usr/share/info/")

        deleteFile(path: "#{stagedPath}/usr/lib/libcom_err.a")
        deleteFile(path: "#{stagedPath}/usr/lib/libe2p.a")
        deleteFile(path: "#{stagedPath}/usr/lib/libext2fs.a")
        deleteFile(path: "#{stagedPath}/usr/lib/libss.a")
    end

    def install
        super

        runInstallInfoCommand(arguments:    "--dir-file=/usr/share/info/dir \
                                            /usr/share/info/libext2fs.info")
    end

end
