--- Prepares the download package before installation
--- Documentation: https://mise.jdx.dev/tool-plugin-development.html#preinstall-hook
--- @param ctx {version: string, runtimeVersion: string} Context
function PLUGIN:PreInstall(ctx)
    local ver = tostring(ctx.version):gsub("^v", "")
    local os_type = RUNTIME.osType:lower()
    local arch = RUNTIME.archType == "arm64" and "arm64" or "amd64"
    local filename

    if os_type == "windows" then
        filename = string.format("coder_%s_windows_%s.zip", ver, arch)
    elseif os_type == "darwin" then
        filename = string.format("coder_%s_darwin_%s.tar.gz", ver, arch)
    else
        filename = string.format("coder_%s_linux_%s.tar.gz", ver, arch)
    end

    return {
        version = ver,
        url = string.format("https://github.com/coder/coder/releases/download/v%s/%s", ver, filename),
        note = string.format("Fetching Coder (%s)...", ver),
    }
end