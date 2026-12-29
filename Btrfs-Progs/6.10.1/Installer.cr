class Target < ISM::Software

    def prepare
        super

        runAutoreconfCommand(   arguments: "-fiv",
                                path: sourcePath)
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
                     path: inSourceBuildPath)
    end

    def build
        super

        runMakeCommand(path: inSourceBuildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       inSourceBuildPath)
    end

end
