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
            prepareOpenrcServiceInstallation(   path:   "#{workPath}/Device-Mapper-Init.d",
                                                name:   "device-mapper")

            prepareOpenrcServiceInstallation(   path:   "#{workPath}/Dmeventd-Init.d",
                                                name:   "dmeventd")

            prepareOpenrcServiceInstallation(   path:   "#{workPath}/Lvm-Monitoring-Init.d",
                                                name:   "lvm-monitoring")

            prepareOpenrcServiceInstallation(   path:   "#{workPath}/Lvm-Init.d",
                                                name:   "lvm")

            prepareOpenrcServiceInstallation(   path:   "#{workPath}/Lvmlockd-Init.d",
                                                name:   "lvmlockd")

            prepareOpenrcServiceInstallation(   path:   "#{workPath}/Lvmpolld-Init.d",
                                                name:   "lvmpolld")

            deleteFile(path: "#{stagedPath}/usr/lib/udev/rules.d/69-dm-lvm.rules")
        end
    end

    def deploy
        if autoDeployServices
            if option(name: "Openrc")
                runRcUpdateCommand(arguments: "add lvm default")
            end
        end
    end

end
