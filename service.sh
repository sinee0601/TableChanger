#!/system/bin/sh
# service.sh - late_start service (boot 완료 무렵 실행)
# 일부 롬(특히 삼성 원UI)은 부팅 후반에 프로퍼티를 다시 덮어쓰므로
# system.prop 로 부족할 때를 대비해 여기서 한 번 더 모델명을 강제 설정한다.
# (DPI/해상도/레이아웃은 건드리지 않음)

# 프로퍼티가 안정화될 때까지 대기
until [ "$(getprop sys.boot_completed)" = "1" ]; do
  sleep 2
done

resetprop -n ro.product.model SM-X700
resetprop -n ro.product.system.model SM-X700
resetprop -n ro.product.vendor.model SM-X700
resetprop -n ro.product.odm.model SM-X700
resetprop -n ro.product.product.model SM-X700
resetprop -n ro.product.system_ext.model SM-X700
