class Target < ISM::Software

    def prepare
        super

        runAutoreconfCommand(   arguments: "-fiv",
                                path: buildPath)
    end

    def configure
        super

        usingGlibc = component(name: "C-Library") == "Glibc"

        backtrace = (usingGlibc ? "--enable-backtrace" : "--disable-backtrace")

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr              \
                                 --disable-static            \
                                 --disable-documentation     \
                                 #{backtrace}",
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
    end

end
