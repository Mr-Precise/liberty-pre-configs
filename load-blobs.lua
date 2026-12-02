local blobs = {
	quic_4pda        = "quic_initial_4pda_to.bin",
	quic_5ka         = "quic_initial_5ka_ru.bin",
	quic_lemana      = "quic_initial_lemana_pro.bin",
	quic_rutube      = "quic_initial_rutube_ru.bin",
	quic_tencent     = "quic_initial_tencent_com.bin",
	quic_google      = "quic_initial_www_google_com.bin",
	quic_google2     = "quic_initial_www_google_com_2.bin",
	quic_google3     = "quic_initial_www_google_com_3.bin",
	quic_dbankcloud  = "quic_initial_dbankcloud_ru.bin",
	quic_android     = "quic_initial_x25519_android_com.bin",
	stun             = "stun.bin",
	stun2            = "stun2.bin",
	tls_4pda         = "tls_clienthello_4pda_to.bin",
	tls_5ka          = "tls_clienthello_5ka_ru.bin",
	tls_sochi_park   = "tls_clienthello_sochi_park.bin",
	tls_google       = "tls_clienthello_www_google_com.bin",
	tls_google2      = "tls_clienthello_www_google_com_2.bin",
	tls_google3      = "tls_clienthello_www_google_com_3.bin",
	tls_sferum       = "tls_clienthello_www_sferum_ru.bin",
	tls_onetrust     = "tls_clienthello_www_onetrust_com.bin",
}

for name, file in pairs(blobs) do
    local f = io.open(file, "rb")
    if f then
        local data = f:read("*a")
        f:close()
        if data and data ~= "" then
            _G[name] = data
        end
    elseif DLOG then
        DLOG("blobs.lua: skipped missing file '" .. file .. "' for '" .. name .. "'")
    end
end
