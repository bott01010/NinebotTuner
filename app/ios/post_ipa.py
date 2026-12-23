# -*- coding: utf-8 -*-
"""给 xtool 产出的未签名 IPA 补齐标准 App 图标（AppIcon60x60@2x/@3x）并写入 CFBundleIcons。
用法：python app/ios/post_ipa.py <in.ipa> <AppIcon.png> <out.ipa>
"""
import io, os, plistlib, subprocess, sys, tempfile, zipfile

def run(cmd):
    subprocess.run(cmd, check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)

def main():
    src, icon, dst = sys.argv[1], sys.argv[2], sys.argv[3]
    tmp = tempfile.mkdtemp(prefix='xc_ipa_')
    icons = {}
    for name, size in [('AppIcon60x60@2x.png', 120), ('AppIcon60x60@3x.png', 180), ('AppIcon76x76@2x~ipad.png', 152)]:
        out = os.path.join(tmp, name)
        run(['ffmpeg', '-y', '-i', icon, '-vf', 'scale=%d:%d:flags=lanczos' % (size, size), '-pix_fmt', 'rgb24', out])
        with open(out, 'rb') as f:
            icons[name] = f.read()

    zin = zipfile.ZipFile(src)
    app = None
    for n in zin.namelist():
        if n.endswith('.app/'):
            app = n
            break
    assert app, 'no .app dir in ipa'
    plist_name = app + 'Info.plist'
    pl = plistlib.loads(zin.read(plist_name))
    pl['CFBundleIcons'] = {
        'CFBundlePrimaryIcon': {
            'CFBundleIconFiles': ['AppIcon60x60'],
            'CFBundleIconName': 'AppIcon',
        }
    }
    # 没有 Assets.car 的图标资源时，CFBundleIconName 会指向不存在的资源，去掉更稳妥
    del pl['CFBundleIcons']['CFBundlePrimaryIcon']['CFBundleIconName']
    new_plist = plistlib.dumps(pl, fmt=plistlib.FMT_BINARY)

    zout = zipfile.ZipFile(dst, 'w', zipfile.ZIP_DEFLATED)
    for info in zin.infolist():
        if info.filename == plist_name:
            zout.writestr(info.filename, new_plist)
            continue
        if info.is_dir():
            zout.writestr(info, b'')
        else:
            zout.writestr(info.filename, zin.read(info.filename))
    for name, data in icons.items():
        zout.writestr(app + name, data, zipfile.ZIP_DEFLATED)
    zout.close()
    print('repacked', dst, os.path.getsize(dst), 'bytes; icons:', ', '.join(icons.keys()))

if __name__ == '__main__':
    main()
