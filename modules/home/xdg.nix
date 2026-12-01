{ config, lib, ... }:
{
  xdg = {
    enable = true;

    userDirs = {
      enable = true;
      setSessionVariables = true;
      desktop = "$HOME";
      templates = "$HOME";
      publicShare = "$HOME";
      documents = "$HOME/documents";
      download = "$HOME/downloads";
      music = "$HOME/music";
      pictures = "$HOME/pictures";
      videos = "$HOME/videos";
    };

    configFile."mimeapps.list" = lib.mkIf config.xdg.mimeApps.enable { force = true; };

    mimeApps =
      let
        associations =
          let
            file-manager = "org.gnome.Nautilus.desktop";
            archive-manager = "org.gnome.FileRoller.desktop";
            editor = "nvim.desktop";
            browser = "librewolf.desktop";
            email = "thunderbird.desktop";
            video-player = "mpv.desktop";
            image-viewer = "swayimg.desktop";
            music-player = "mpv.desktop";
          in
          {
            "image/gif" = [ image-viewer ];
            "image/jpeg" = [ image-viewer ];
            "image/png" = [ image-viewer ];
            "image/webp" = [ image-viewer ];
            "inode/directory" = [ file-manager ];
            "text/csv" = [ editor ];
            "text/plain" = [ editor ];
            "video/mp4" = [ video-player ];
            "video/webm" = [ video-player ];
            "video/matroska" = [ video-player ];
            "video/x-matroska" = [ video-player ];
            "audio/mpeg" = [ music-player ];
            "audio/flac" = [ music-player ];
            "audio/ogg" = [ music-player ];
            "audio/wav" = [ music-player ];
            "x-scheme-handler/mailto" = [ email ];
            "message/rfc822" = [ email ];
            "x-scheme-handler/mid" = [ email ];
            "x-scheme-handler/news" = [ email ];
            "x-scheme-handler/snews" = [ email ];
            "x-scheme-handler/nntp" = [ email ];
            "x-scheme-handler/feed" = [ email ];
            "application/rss+xml" = [ email ];
            "application/x-extension-rss" = [ email ];
            "x-scheme-handler/webcal" = [ email ];
            "text/calendar" = [ email ];
            "application/x-extension-ics" = [ email ];
            "x-scheme-handler/webcals" = [ email ];
            "application/pdf" = [ "sioyek.desktop" ];
            "application/epub+zip" = [ "rocks.koreader.koreader.desktop" ];
            "application/zip" = [ archive-manager ];
            "application/x-zip" = [ archive-manager ];
            "application/x-zip-compressed" = [ archive-manager ];
            "application/x-tar" = [ archive-manager ];
            "application/gzip" = [ archive-manager ];
            "application/x-gzip" = [ archive-manager ];
            "application/x-compressed-tar" = [ archive-manager ];
            "application/bzip2" = [ archive-manager ];
            "application/x-bzip" = [ archive-manager ];
            "application/x-bzip-compressed-tar" = [ archive-manager ];
            "application/x-xz" = [ archive-manager ];
            "application/x-xz-compressed-tar" = [ archive-manager ];
            "application/zstd" = [ archive-manager ];
            "application/x-zstd-compressed-tar" = [ archive-manager ];
            "application/x-7z-compressed" = [ archive-manager ];
            "application/vnd.rar" = [ archive-manager ];
            "application/x-rar" = [ archive-manager ];
            "application/x-rar-compressed" = [ archive-manager ];
            "text/html" = [ browser ];
            "x-scheme-handler/http" = [ browser ];
            "x-scheme-handler/https" = [ browser ];
            "x-scheme-handler/chrome" = [ browser ];
            "application/x-extension-htm" = [ browser ];
            "application/x-extension-html" = [ browser ];
            "application/x-extension-shtml" = [ browser ];
            "application/xhtml+xml" = [ browser ];
            "application/x-extension-xhtml" = [ browser ];
            "application/x-extension-xht" = [ browser ];
            "x-scheme-handler/magnet" = [ "qbittorrent.desktop" ];
            "application/vnd.oasis.opendocument.text" = [ "libreoffice-writer.desktop" ];
            "application/vnd.openxmlformats-officedocument.wordprocessingml.document" = [
              "libreoffice-writer.desktop"
            ];
          };
      in
      {
        enable = true;
        defaultApplications = associations;
        associations.added = associations;
      };
  };
}
