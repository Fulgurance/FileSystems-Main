class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr      \
                                 --bindir=/usr/sbin  \
                                 --sysconfdir=/etc   \
                                 --enable-manpages   \
                                 --disable-static",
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
            prepareOpenrcServiceInstallation(   path:   "#{workPath}/Udev-Postmount-Init.d",
                                                name:   "udev-postmount")
        end
    end

    def install
        super

        runUdevadmCommand(arguments: "hwdb --update")
    end

    def deploy
        if autoDeployServices
            if option(name: "Openrc")
                runRcUpdateCommand(arguments: "add udev sysinit")
                runRcUpdateCommand(arguments: "add udev-trigger sysinit")
            end
        end
    end

end
