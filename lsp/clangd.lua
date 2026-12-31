-- =========================================
-- CLANGD LANGUAGE SERVER
-- C / C++ DEVELOPMENT
-- =========================================

return {
    cmd = {
        "clangd",

        "--background-index", -- Mengindeks proyek di belakang layar
        "--clang-tidy", -- Mengaktifkan pemeriksaan clang-tidy

        "--header-insertion=iwyu", -- Membantu menyisipkan header yang diperlukan
        "--completion-style=detailed", -- Menampilkan informasi autocomplete lebih lengkap

        "--function-arg-placeholders", -- Memberikan placeholder argumen fungsi
        "--fallback-style=llvm", -- Menggunakan gaya format LLVM sebagai fallback
    },

    filetypes = {
        "c",
        "cpp",
        "objc",
        "objcpp",
    },

    root_markers = {
        "compile_commands.json",
        "compile_flags.txt",
        ".clangd",
        ".git",
    },
}
