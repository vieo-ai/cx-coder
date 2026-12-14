--- Exports environment variables and path adjustments for Mise
--- Documentation: https://mise.jdx.dev/tool-plugin-development.html#envkeys-hook
--- @param ctx {path: string, version: string} Context
function PLUGIN:EnvKeys(ctx)
    local mainPath = ctx.path
    local os_type = RUNTIME.osType:lower()
    local sep = os_type == "windows" and "\\" or "/"
    local clause_data = os.getenv("CLAUSE_DATA_DIR") or ""
    local clause_cache = os.getenv("CLAUSE_CACHE_DIR") or ""

    local config_dir = (clause_data ~= "") and (clause_data .. sep .. "coder") or (mainPath .. sep .. "config")
    local cache_dir = (clause_cache ~= "") and (clause_cache .. sep .. "coder") or (mainPath .. sep .. "cache")

    return {
        { key = "PATH", value = mainPath },
        { key = "CODER_HOME", value = mainPath },
        { key = "CODER_CONFIG_DIR", value = config_dir },
        { key = "CODER_CACHE_DIR", value = cache_dir },
        { key = "CODER_TELEMETRY_ENABLE", value = "false" },
    }
end