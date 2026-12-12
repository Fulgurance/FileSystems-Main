class Target < ISM::Software

    def prepare
        super

        runAutoreconfCommand(   arguments: "-fiv",
                                path: buildDirectoryPath)
    end

    def configure
        super

        usingGlibc = component("C-Library").uniqueDependencyIsEnabled("@ProgrammingTools-Main:Glibc")

        backtrace = (usingGlibc ? "--enable-backtrace" : "--disable-backtrace")

        configureSource(arguments:  "--prefix=/usr              \
                                    --disable-static            \
                                    --disable-documentation     \
                                    #{backtrace}",
                        path:       buildDirectoryPath,
                        environment: {"PYTHON" => "/usr/bin/python3"})
    end

    def build
        super

        makeSource(path: buildDirectoryPath,
                        environment: {"PYTHON" => "/usr/bin/python3"})
    end

    def prepareInstallation
        super

        makeSource( arguments:  "DESTDIR=#{builtSoftwareDirectoryPath}#{Ism.settings.rootPath} install",
                    path:       buildDirectoryPath,
                        environment: {"PYTHON" => "/usr/bin/python3"})
    end

end
