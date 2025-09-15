help([[uv: ultra-fast Python package & environment manager (Astral)]])
whatis("Name: uv")
whatis("Version: 0.8.17")
whatis("Category: Python, packaging")
whatis("Description: Fast Python package & environment manager by Astral")

local uv_root = "/RAID2/tool/uv/versions/uv-0.8.17"
local uv_bin  = pathJoin(uv_root, "bin")

prepend_path("PATH", uv_bin)

-- 共用快取、Python 安裝位置與 wheelhouse
setenv("UV_CACHE_DIR", "/RAID2/tool/uv/cache")
setenv("UV_PYTHON_INSTALL_DIR", "/RAID2/tool/uv/python")
setenv("UV_WHEELHOUSE", "/RAID2/tool/uv/wheelhouse")

-- uv 預設對 NFS 友善：避免硬連結問題
setenv("UV_LINK_MODE", "copy")

-- 方便別名
set_alias("uv-off-install", 'uv pip install --no-index --find-links=/RAID2/tool/uv/wheelhouse')

local function colored(txt, code)
  -- 若不想要顏色（TERM=dumb 或 LMOD_COLORIZE=no），就回傳純文字
  local t = (os.getenv("TERM") or "")
  local lc = (os.getenv("LMOD_COLORIZE") or "yes"):lower()
  if t == "dumb" or lc == "no" then return txt end
  return string.format("\27[%sm%s\27[0m", code, txt)
end
if (mode() == "load") then
  local yellow_license = colored("uv/0.8.17", "1;32")  -- 33 = yellow
  LmodMessage("[MOD] Loaded python venv: " .. yellow_license)
end
