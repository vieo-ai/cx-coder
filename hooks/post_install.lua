--- Performs additional setup after installation
--- Documentation: https://mise.jdx.dev/tool-plugin-development.html#postinstall-hook
--- @param ctx {rootPath: string, runtimeVersion: string, sdkInfo: table} Context
function PLUGIN:PostInstall(ctx)
    local sdkInfo = ctx.sdkInfo[PLUGIN.name]
    local target_dir = sdkInfo.path
    local os_type = RUNTIME.osType:lower()
    local is_win = (os_type == "windows")

    if is_win then
        -- Normalize extracted layout so coder.exe sits directly in target_dir
        local cmd = string.format(
            'powershell -NoProfile -Command "'
                .. "$dest = '%s'; "
                .. "$exe = Get-ChildItem -LiteralPath $dest -Filter 'coder.exe' -Recurse | Select-Object -First 1; "
                .. 'if ($exe -and $exe.DirectoryName -ne $dest) { Move-Item -LiteralPath $exe.FullName -Destination (Join-Path $dest "coder.exe") -Force };'
                .. '"',
            target_dir
        )
        local code = os.execute(cmd)
        if code ~= 0 and code ~= true then
            error("[coder] Failed to finalize Windows binary in " .. target_dir)
        end
    else
        -- Normalize extracted layout so coder sits directly in target_dir and is executable
        local cmd = string.format(
            'set -e; cd "%s"; '
                .. 'if [ ! -f "./coder" ]; then '
                .. '  FOUND=$(find . -maxdepth 3 -type f -name "coder" | head -n 1); '
                .. '  if [ -n "$FOUND" ]; then mv "$FOUND" ./coder; fi; '
                .. 'fi; '
                .. 'chmod +x ./coder',
            target_dir
        )
        local code = os.execute(cmd)
        if code ~= 0 and code ~= true then
            error("[coder] Failed to finalize POSIX binary in " .. target_dir)
        end
    end
end