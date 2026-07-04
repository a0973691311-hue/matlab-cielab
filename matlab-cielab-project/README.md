# MATLAB CIELAB Image Picker

這是一個簡單的 MATLAB 小專案，可以讓使用者載入圖片，點選圖片位置後取得該位置的 CIELAB 色度值，也可以切換到兩點模式計算色差。

## 功能

- 載入 JPG、PNG、BMP、TIF 圖片
- 點選單一位置並顯示 `L* a* b*`
- 點選兩個位置並計算 `Delta E 76`
- 在圖片上標記點位與顯示結果

## 使用方式

1. 在 MATLAB 中開啟此資料夾。
2. 執行：

```matlab
ColorLabPicker
```

3. 選擇圖片。
4. 選擇模式：
   - `Inspect one point CIELAB`
   - `Measure color difference between two points`
5. 在圖片上點選一個或兩個位置。

## 色差公式

目前使用 CIE76，也就是 CIELAB 空間中的歐氏距離：

```matlab
DeltaE = sqrt((L1 - L2)^2 + (a1 - a2)^2 + (b1 - b2)^2)
```

## 需求

- MATLAB
- Image Processing Toolbox

