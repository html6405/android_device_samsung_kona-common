# Model-specific, hash-anchored PARAM logo ranges.
case "$(getprop ro.product.model)" in
    GT-N5100|GT-N5110)
        param=/dev/block/mmcblk0p4
        offset=389120
        size=129747
        header_sha=b1fcd2e4bda4f06626e4c4d711d3babbe29fcb6c31c583361a650ef1fc467377
        target_sha=f4f48350a723ddc797664fbf12e46ecfa3d77f8f6190aaa52aac04a458842e87
        ;;
    GT-N5120)
        param=/dev/block/mmcblk0p8
        offset=389120
        size=129266
        header_sha=9f922be8bcfcf1ea46de76a3bcf4ffea2edc1141aeba36fbc39f0d42259c2387
        target_sha=715437dc025e5198d5a0b45768317e2aafd48726dd09d25d40ca716c9993fe2e
        ;;
    *) fail "unsupported model" ;;
esac
