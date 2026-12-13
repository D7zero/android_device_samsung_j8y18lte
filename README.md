# Samsung Galaxy J8 (j8y18lte / SM-J810G) — Mainline LineageOS 24.0 (Android 17)

Source-only device tree targeting Linux 6.19.5 (msm8953-mainline) and lk2nd.
No proprietary firmware blobs or compiled binaries are included.

## Included Files
- patches/lk2nd-j8y18lte-board-id.patch: Adds Rev00-Rev03 qcom,board-id entries to sdm450-samsung-r04.dts in msm8916-mainline/lk2nd.
- manifests/j8y18lte.xml: Local manifest for syncing lineage-24.0 + mainline dependencies.

## Cloud Build Setup (LineageOS 24.0)
Run on a cloud build VM (not on a 4 GB RAM PC):
1. repo init -u https://github.com/LineageOS/android.git -b lineage-24.0 --git-lfs
2. mkdir -p .repo/local_manifests
3. Copy manifests/j8y18lte.xml into .repo/local_manifests/
4. repo sync -c --no-clone-bundle --no-tags -j$(nproc)
5. source build/envsetup.sh && breakfast j8y18lte

## Remaining Device-Specific Items (Local / Pre-Boot)
- Supply extracted proprietary blobs locally (not committed): GPU zap shader (a506_zap.mdt/b00/b01/b02), Tfa9896.cnt, and WCNSS_qcom_wlan_nv.bin.
- Verify J8 GPT partition sizes and /metadata partition availability on the physical device before final BoardConfig.mk / fstab.j8y18lte lock-in.
- Add ALSA UCM2 profile for samsung-gmax (tfa9896 speaker codec).
