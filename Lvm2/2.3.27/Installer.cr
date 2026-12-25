class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr      \
                                 --enable-cmdlib     \
                                 --enable-pkgconfig  \
                                 --enable-udev_sync",
                     path: buildPath)
    end

    def build
        super

        runMakeCommand(path: buildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath)

        if option(name: "Openrc")

            deleteFile(path: "#{stagedPath}/usr/lib/udev/rules.d/69-dm-lvm.rules")
        end
    end

end
