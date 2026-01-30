# -*- mode: python ; coding: utf-8 -*-

block_cipher = None

a = Analysis(
    ['NSE_Option_Chain_Analyzer.py'],
    pathex=[],
    binaries=[],
    datas=[
        ('nse_logo.png', '.'),
        ('nse_logo.ico', '.'),
    ],
    hiddenimports=[
        'pandas',
        'requests',
        'tksheet',
        'streamtologger',
        'brotli',
        'win10toast',
        'pandas._libs.tslibs.timedeltas',
        'pandas._libs.tslibs.nattype',
        'pandas._libs.tslibs.np_datetime',
        'pandas._libs.skiplist',
    ],
    hookspath=[],
    hooksconfig={},
    runtime_hooks=[],
    excludes=[],
    win_no_prefer_redirects=False,
    win_private_assemblies=False,
    cipher=block_cipher,
    noarchive=False,
)

pyz = PYZ(a.pure, a.zipped_data, cipher=block_cipher)

exe = EXE(
    pyz,
    a.scripts,
    a.binaries,
    a.zipfiles,
    a.datas,
    [],
    name='NSE_Option_Chain_Analyzer',
    debug=False,
    bootloader_ignore_signals=False,
    strip=False,
    upx=True,
    upx_exclude=[],
    runtime_tmpdir=None,
    console=False,
    disable_windowed_traceback=False,
    argv_emulation=False,
    target_arch=None,
    codesign_identity=None,
    entitlements_file=None,
    icon='nse_logo.ico',
)
