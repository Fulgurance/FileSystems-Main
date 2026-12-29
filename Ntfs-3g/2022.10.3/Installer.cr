class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr          \
                                 --disable-static        \
                                 --with-fuse=internal    \
                                 --disable-doc",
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

        createSymlink(   target: "../bin/ntfs-3g",
                    path:   "#{stagedPath}/usr/sbin/mount.ntfs",
                    type:   :symbolicLink)

        createSymlink(   target: "ntfs-3g.8",
                    path:   "#{stagedPath}/usr/share/man/man8/mount.ntfs.8",
                    type:   :symbolicLink)
    end

end
