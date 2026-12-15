patchelf --set-interpreter "$(patchelf --print-interpreter "$(command -v ls)")" sizer
