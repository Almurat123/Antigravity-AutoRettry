# AntigravityAutoRetry

[English](#english) | [中文](#中文) | [日本語](#日本語) | [한국어](#한국어) | [Español](#español) | [Français](#français) | [Deutsch](#deutsch) | [Русский](#русский)

---

## English

### Overview

**AntigravityAutoRetry** is a smart Hammerspoon Spoon that provides automatic retry functionality for Antigravity (a VS Code-like IDE). It uses pixel color detection to intelligently detect when a retry button is present and automatically clicks it. Calibrate once, and it runs silently in the background.

### Features

- ✅ **Smart Detection**: Uses pixel color matching to detect the retry button
- ✅ **Silent Operation**: Runs in the background without interruption
- ✅ **One-Time Calibration**: Set up once and forget
- ✅ **Configurable**: Adjustable interval, tolerance, and hotkeys
- ✅ **Non-Intrusive**: Only clicks when the retry button is actually present

### Installation

1. **Install Hammerspoon** (if not already installed)
   - Download from [hammerspoon.org](https://www.hammerspoon.org/)
   - Install and launch Hammerspoon

2. **Install the Spoon**
   ```bash
   # Create Spoons directory if it doesn't exist
   mkdir -p ~/.hammerspoon/Spoons
   
   # Copy the AntigravityAutoRetry.spoon directory to Spoons
   cp -r AntigravityAutoRetry.spoon ~/.hammerspoon/Spoons/
   ```

3. **Configure Hammerspoon**
   Add to `~/.hammerspoon/init.lua`:
   ```lua
   hs.loadSpoon("AntigravityAutoRetry"):start()
   ```

4. **Reload Hammerspoon Config**
   - Click the Hammerspoon menu bar icon
   - Select "Reload Config"

### Permissions

Enable **Accessibility** permission for Hammerspoon:

1. Open **System Settings** (or System Preferences on older macOS)
2. Go to **Privacy & Security** → **Accessibility**
3. Enable **Hammerspoon**
4. If prompted, restart Hammerspoon

### Hotkeys

| Action | Hotkey | Description |
|--------|--------|-------------|
| Toggle ON/OFF | `Cmd + Ctrl + R` | Enable or disable auto-retry |
| Calibrate | `Cmd + Ctrl + K` | Calibrate at mouse position (place mouse on Retry button center) |
| Test Click | `Cmd + Ctrl + P` | Manually trigger a single click for testing |

### How Calibration Works

1. Open Antigravity and ensure the Retry button is visible
2. Move your mouse to the **center** of the Retry button
3. Press `Cmd + Ctrl + K` to calibrate
4. The tool will store:
   - The relative position within the focused window (`rx`, `ry`)
   - The pixel color at that point (`expected` RGB values)

### Configuration

Configuration is saved at: `~/.hammerspoon/AntigravityAutoRetry.json`

You can manually edit this file to adjust settings:

```json
{
  "appName": "Antigravity",
  "intervalSec": 10,
  "enabled": true,
  "rx": 0.94,
  "ry": 0.94,
  "expected": {
    "r": 0.20,
    "g": 0.55,
    "b": 0.95
  },
  "tolerance": 0.18,
  "showClickAlert": false
}
```

#### Configuration Options

- **`intervalSec`** (default: `10`): Check interval in seconds
- **`tolerance`** (default: `0.18`): Color matching tolerance
  - Increase if theme/brightness changes (try `0.22` ~ `0.28`)
  - Lower values = stricter matching
  - Higher values = more lenient matching
- **`showClickAlert`** (default: `false`): Show alert every time a click is performed
- **`rx`, `ry`**: Relative position of the retry button (0.0 to 1.0)
- **`expected`**: Expected RGB color values (0.0 to 1.0)

### Troubleshooting

**Issue**: Tool doesn't click the retry button
- **Solution**: Recalibrate with `Cmd + Ctrl + K` when the retry button is visible
- Check that the tolerance value is appropriate for your theme

**Issue**: Tool clicks at wrong position
- **Solution**: Recalibrate with mouse positioned at the exact center of the retry button

**Issue**: Tool doesn't start
- **Solution**: Check that Hammerspoon has Accessibility permissions
- Verify the spoon is in `~/.hammerspoon/Spoons/AntigravityAutoRetry.spoon/`

### License

MIT License - see [LICENSE](LICENSE) file for details.

---

## 中文

### 概述

**AntigravityAutoRetry** 是一个智能的 Hammerspoon Spoon，为 Antigravity（类似 VS Code 的 IDE）提供自动重试功能。它使用像素颜色检测来智能识别重试按钮何时出现，并自动点击它。只需校准一次，即可在后台静默运行。

### 功能特点

- ✅ **智能检测**：使用像素颜色匹配来检测重试按钮
- ✅ **静默运行**：在后台运行，不会干扰工作
- ✅ **一次校准**：设置一次即可，无需重复配置
- ✅ **可配置**：可调整检查间隔、容差和快捷键
- ✅ **非侵入式**：仅在重试按钮实际存在时才点击

### 安装

1. **安装 Hammerspoon**（如果尚未安装）
   - 从 [hammerspoon.org](https://www.hammerspoon.org/) 下载
   - 安装并启动 Hammerspoon

2. **安装 Spoon**
   ```bash
   # 如果 Spoons 目录不存在则创建
   mkdir -p ~/.hammerspoon/Spoons
   
   # 将 AntigravityAutoRetry.spoon 目录复制到 Spoons
   cp -r AntigravityAutoRetry.spoon ~/.hammerspoon/Spoons/
   ```

3. **配置 Hammerspoon**
   在 `~/.hammerspoon/init.lua` 中添加：
   ```lua
   hs.loadSpoon("AntigravityAutoRetry"):start()
   ```

4. **重新加载 Hammerspoon 配置**
   - 点击 Hammerspoon 菜单栏图标
   - 选择 "Reload Config"

### 权限设置

为 Hammerspoon 启用**辅助功能**权限：

1. 打开**系统设置**（或旧版 macOS 的"系统偏好设置"）
2. 前往**隐私与安全性** → **辅助功能**
3. 启用 **Hammerspoon**
4. 如果提示，请重启 Hammerspoon

### 快捷键

| 操作 | 快捷键 | 说明 |
|------|--------|------|
| 开启/关闭 | `Cmd + Ctrl + R` | 启用或禁用自动重试 |
| 校准 | `Cmd + Ctrl + K` | 在鼠标位置校准（将鼠标放在重试按钮中心） |
| 测试点击 | `Cmd + Ctrl + P` | 手动触发单次点击进行测试 |

### 校准方法

1. 打开 Antigravity，确保重试按钮可见
2. 将鼠标移动到重试按钮的**中心**
3. 按 `Cmd + Ctrl + K` 进行校准
4. 工具将保存：
   - 在聚焦窗口内的相对位置（`rx`、`ry`）
   - 该点的像素颜色（`expected` RGB 值）

### 配置

配置文件保存在：`~/.hammerspoon/AntigravityAutoRetry.json`

您可以手动编辑此文件来调整设置：

```json
{
  "appName": "Antigravity",
  "intervalSec": 10,
  "enabled": true,
  "rx": 0.94,
  "ry": 0.94,
  "expected": {
    "r": 0.20,
    "g": 0.55,
    "b": 0.95
  },
  "tolerance": 0.18,
  "showClickAlert": false
}
```

#### 配置选项

- **`intervalSec`**（默认：`10`）：检查间隔（秒）
- **`tolerance`**（默认：`0.18`）：颜色匹配容差
  - 如果主题/亮度发生变化，请增加此值（尝试 `0.22` ~ `0.28`）
  - 较低的值 = 更严格的匹配
  - 较高的值 = 更宽松的匹配
- **`showClickAlert`**（默认：`false`）：每次执行点击时显示提示
- **`rx`、`ry`**：重试按钮的相对位置（0.0 到 1.0）
- **`expected`**：预期的 RGB 颜色值（0.0 到 1.0）

### 故障排除

**问题**：工具不点击重试按钮
- **解决方案**：当重试按钮可见时，使用 `Cmd + Ctrl + K` 重新校准
- 检查容差值是否适合您的主题

**问题**：工具点击位置错误
- **解决方案**：将鼠标精确放在重试按钮中心后重新校准

**问题**：工具无法启动
- **解决方案**：检查 Hammerspoon 是否具有辅助功能权限
- 确认 spoon 位于 `~/.hammerspoon/Spoons/AntigravityAutoRetry.spoon/`

### 许可证

MIT 许可证 - 详见 [LICENSE](LICENSE) 文件。

---

## 日本語

### 概要

**AntigravityAutoRetry** は、Antigravity（VS Code のような IDE）向けの自動リトライ機能を提供するスマートな Hammerspoon Spoon です。ピクセルカラー検出を使用して、リトライボタンが存在するタイミングをインテリジェントに検出し、自動的にクリックします。一度キャリブレーションすれば、バックグラウンドで静かに動作します。

### 機能

- ✅ **スマート検出**: ピクセルカラーマッチングを使用してリトライボタンを検出
- ✅ **サイレント動作**: 中断なくバックグラウンドで実行
- ✅ **一度のキャリブレーション**: 一度設定すれば完了
- ✅ **設定可能**: 間隔、許容値、ホットキーを調整可能
- ✅ **非侵入的**: リトライボタンが実際に存在する場合のみクリック

### インストール

1. **Hammerspoon をインストール**（まだインストールしていない場合）
   - [hammerspoon.org](https://www.hammerspoon.org/) からダウンロード
   - インストールして Hammerspoon を起動

2. **Spoon をインストール**
   ```bash
   # Spoons ディレクトリが存在しない場合は作成
   mkdir -p ~/.hammerspoon/Spoons
   
   # AntigravityAutoRetry.spoon ディレクトリを Spoons にコピー
   cp -r AntigravityAutoRetry.spoon ~/.hammerspoon/Spoons/
   ```

3. **Hammerspoon を設定**
   `~/.hammerspoon/init.lua` に追加：
   ```lua
   hs.loadSpoon("AntigravityAutoRetry"):start()
   ```

4. **Hammerspoon 設定をリロード**
   - Hammerspoon メニューバーアイコンをクリック
   - "Reload Config" を選択

### 権限

Hammerspoon の**アクセシビリティ**権限を有効化：

1. **システム設定**を開く（古い macOS の場合は「システム環境設定」）
2. **プライバシーとセキュリティ** → **アクセシビリティ**に移動
3. **Hammerspoon** を有効化
4. プロンプトが表示された場合は、Hammerspoon を再起動

### ホットキー

| 操作 | ホットキー | 説明 |
|------|-----------|------|
| ON/OFF 切り替え | `Cmd + Ctrl + R` | 自動リトライを有効/無効化 |
| キャリブレーション | `Cmd + Ctrl + K` | マウス位置でキャリブレーション（リトライボタンの中心にマウスを配置） |
| テストクリック | `Cmd + Ctrl + P` | テスト用に手動で単一クリックをトリガー |

### キャリブレーションの仕組み

1. Antigravity を開き、リトライボタンが表示されていることを確認
2. マウスをリトライボタンの**中心**に移動
3. `Cmd + Ctrl + K` を押してキャリブレーション
4. ツールは以下を保存します：
   - フォーカスされたウィンドウ内の相対位置（`rx`、`ry`）
   - そのポイントのピクセルカラー（`expected` RGB 値）

### 設定

設定は以下に保存されます：`~/.hammerspoon/AntigravityAutoRetry.json`

このファイルを手動で編集して設定を調整できます：

```json
{
  "appName": "Antigravity",
  "intervalSec": 10,
  "enabled": true,
  "rx": 0.94,
  "ry": 0.94,
  "expected": {
    "r": 0.20,
    "g": 0.55,
    "b": 0.95
  },
  "tolerance": 0.18,
  "showClickAlert": false
}
```

#### 設定オプション

- **`intervalSec`**（デフォルト：`10`）：チェック間隔（秒）
- **`tolerance`**（デフォルト：`0.18`）：カラーマッチング許容値
  - テーマ/明るさが変更された場合は増やす（`0.22` ~ `0.28` を試す）
  - 低い値 = より厳密なマッチング
  - 高い値 = より緩いマッチング
- **`showClickAlert`**（デフォルト：`false`）：クリックが実行されるたびにアラートを表示
- **`rx`、`ry`**：リトライボタンの相対位置（0.0 から 1.0）
- **`expected`**：期待される RGB カラー値（0.0 から 1.0）

### トラブルシューティング

**問題**: ツールがリトライボタンをクリックしない
- **解決策**: リトライボタンが表示されているときに `Cmd + Ctrl + K` で再キャリブレーション
- 許容値がテーマに適しているか確認

**問題**: ツールが間違った位置をクリックする
- **解決策**: マウスをリトライボタンの正確な中心に配置して再キャリブレーション

**問題**: ツールが起動しない
- **解決策**: Hammerspoon にアクセシビリティ権限があるか確認
- spoon が `~/.hammerspoon/Spoons/AntigravityAutoRetry.spoon/` にあることを確認

### ライセンス

MIT ライセンス - 詳細は [LICENSE](LICENSE) ファイルを参照。

---

## 한국어

### 개요

**AntigravityAutoRetry**는 Antigravity(VS Code와 유사한 IDE)를 위한 자동 재시도 기능을 제공하는 스마트한 Hammerspoon Spoon입니다. 픽셀 색상 감지를 사용하여 재시도 버튼이 존재할 때를 지능적으로 감지하고 자동으로 클릭합니다. 한 번만 보정하면 백그라운드에서 조용히 실행됩니다.

### 기능

- ✅ **스마트 감지**: 픽셀 색상 매칭을 사용하여 재시도 버튼 감지
- ✅ **조용한 작동**: 중단 없이 백그라운드에서 실행
- ✅ **한 번의 보정**: 한 번 설정하면 완료
- ✅ **설정 가능**: 간격, 허용 오차, 단축키 조정 가능
- ✅ **비침입적**: 재시도 버튼이 실제로 존재할 때만 클릭

### 설치

1. **Hammerspoon 설치**（아직 설치하지 않은 경우）
   - [hammerspoon.org](https://www.hammerspoon.org/)에서 다운로드
   - 설치하고 Hammerspoon 실행

2. **Spoon 설치**
   ```bash
   # Spoons 디렉토리가 없으면 생성
   mkdir -p ~/.hammerspoon/Spoons
   
   # AntigravityAutoRetry.spoon 디렉토리를 Spoons로 복사
   cp -r AntigravityAutoRetry.spoon ~/.hammerspoon/Spoons/
   ```

3. **Hammerspoon 설정**
   `~/.hammerspoon/init.lua`에 추가：
   ```lua
   hs.loadSpoon("AntigravityAutoRetry"):start()
   ```

4. **Hammerspoon 설정 다시 로드**
   - Hammerspoon 메뉴바 아이콘 클릭
   - "Reload Config" 선택

### 권한

Hammerspoon의**접근성** 권한 활성화：

1. **시스템 설정** 열기（이전 macOS의 경우「시스템 환경설정」）
2. **개인정보 보호 및 보안** → **접근성**으로 이동
3. **Hammerspoon** 활성화
4. 프롬프트가 표시되면 Hammerspoon 재시작

### 단축키

| 작업 | 단축키 | 설명 |
|------|--------|------|
| 켜기/끄기 | `Cmd + Ctrl + R` | 자동 재시도 활성화/비활성화 |
| 보정 | `Cmd + Ctrl + K` | 마우스 위치에서 보정（재시도 버튼 중심에 마우스 배치） |
| 테스트 클릭 | `Cmd + Ctrl + P` | 테스트를 위해 수동으로 단일 클릭 트리거 |

### 보정 방법

1. Antigravity를 열고 재시도 버튼이 보이는지 확인
2. 마우스를 재시도 버튼의**중심**으로 이동
3. `Cmd + Ctrl + K`를 눌러 보정
4. 도구는 다음을 저장합니다：
   - 포커스된 창 내의 상대 위치（`rx`、`ry`）
   - 해당 지점의 픽셀 색상（`expected` RGB 값）

### 설정

설정은 다음에 저장됩니다：`~/.hammerspoon/AntigravityAutoRetry.json`

이 파일을 수동으로 편집하여 설정을 조정할 수 있습니다：

```json
{
  "appName": "Antigravity",
  "intervalSec": 10,
  "enabled": true,
  "rx": 0.94,
  "ry": 0.94,
  "expected": {
    "r": 0.20,
    "g": 0.55,
    "b": 0.95
  },
  "tolerance": 0.18,
  "showClickAlert": false
}
```

#### 설정 옵션

- **`intervalSec`**（기본값：`10`）：확인 간격（초）
- **`tolerance`**（기본값：`0.18`）：색상 매칭 허용 오차
  - 테마/밝기가 변경된 경우 증가（`0.22` ~ `0.28` 시도）
  - 낮은 값 = 더 엄격한 매칭
  - 높은 값 = 더 느슨한 매칭
- **`showClickAlert`**（기본값：`false`）：클릭이 실행될 때마다 알림 표시
- **`rx`、`ry`**：재시도 버튼의 상대 위치（0.0 ~ 1.0）
- **`expected`**：예상 RGB 색상 값（0.0 ~ 1.0）

### 문제 해결

**문제**: 도구가 재시도 버튼을 클릭하지 않음
- **해결책**: 재시도 버튼이 보일 때 `Cmd + Ctrl + K`로 다시 보정
- 허용 오차 값이 테마에 적합한지 확인

**문제**: 도구가 잘못된 위치를 클릭함
- **해결책**: 마우스를 재시도 버튼의 정확한 중심에 배치하고 다시 보정

**문제**: 도구가 시작되지 않음
- **해결책**: Hammerspoon에 접근성 권한이 있는지 확인
- spoon이 `~/.hammerspoon/Spoons/AntigravityAutoRetry.spoon/`에 있는지 확인

### 라이선스

MIT 라이선스 - 자세한 내용은 [LICENSE](LICENSE) 파일을 참조하세요.

---

## Español

### Resumen

**AntigravityAutoRetry** es un Spoon inteligente de Hammerspoon que proporciona funcionalidad de reintento automático para Antigravity (un IDE similar a VS Code). Utiliza detección de color de píxeles para detectar inteligentemente cuando un botón de reintento está presente y hacer clic automáticamente. Calibre una vez y se ejecutará silenciosamente en segundo plano.

### Características

- ✅ **Detección Inteligente**: Utiliza coincidencia de color de píxeles para detectar el botón de reintento
- ✅ **Operación Silenciosa**: Se ejecuta en segundo plano sin interrupciones
- ✅ **Calibración Única**: Configúrelo una vez y olvídese
- ✅ **Configurable**: Intervalo, tolerancia y atajos ajustables
- ✅ **No Intrusivo**: Solo hace clic cuando el botón de reintento está realmente presente

### Instalación

1. **Instalar Hammerspoon** (si aún no está instalado)
   - Descargar desde [hammerspoon.org](https://www.hammerspoon.org/)
   - Instalar y ejecutar Hammerspoon

2. **Instalar el Spoon**
   ```bash
   # Crear directorio Spoons si no existe
   mkdir -p ~/.hammerspoon/Spoons
   
   # Copiar el directorio AntigravityAutoRetry.spoon a Spoons
   cp -r AntigravityAutoRetry.spoon ~/.hammerspoon/Spoons/
   ```

3. **Configurar Hammerspoon**
   Agregar a `~/.hammerspoon/init.lua`:
   ```lua
   hs.loadSpoon("AntigravityAutoRetry"):start()
   ```

4. **Recargar Configuración de Hammerspoon**
   - Hacer clic en el icono de la barra de menú de Hammerspoon
   - Seleccionar "Reload Config"

### Permisos

Habilitar permiso de **Accesibilidad** para Hammerspoon:

1. Abrir **Configuración del Sistema** (o Preferencias del Sistema en macOS antiguos)
2. Ir a **Privacidad y Seguridad** → **Accesibilidad**
3. Habilitar **Hammerspoon**
4. Si se solicita, reiniciar Hammerspoon

### Atajos de Teclado

| Acción | Atajo | Descripción |
|--------|-------|-------------|
| Activar/Desactivar | `Cmd + Ctrl + R` | Habilitar o deshabilitar reintento automático |
| Calibrar | `Cmd + Ctrl + K` | Calibrar en la posición del mouse (colocar mouse en el centro del botón Reintentar) |
| Clic de Prueba | `Cmd + Ctrl + P` | Activar manualmente un solo clic para pruebas |

### Cómo Funciona la Calibración

1. Abrir Antigravity y asegurarse de que el botón Reintentar sea visible
2. Mover el mouse al **centro** del botón Reintentar
3. Presionar `Cmd + Ctrl + K` para calibrar
4. La herramienta guardará:
   - La posición relativa dentro de la ventana enfocada (`rx`, `ry`)
   - El color del píxel en ese punto (valores RGB `expected`)

### Configuración

La configuración se guarda en: `~/.hammerspoon/AntigravityAutoRetry.json`

Puede editar manualmente este archivo para ajustar la configuración:

```json
{
  "appName": "Antigravity",
  "intervalSec": 10,
  "enabled": true,
  "rx": 0.94,
  "ry": 0.94,
  "expected": {
    "r": 0.20,
    "g": 0.55,
    "b": 0.95
  },
  "tolerance": 0.18,
  "showClickAlert": false
}
```

#### Opciones de Configuración

- **`intervalSec`** (predeterminado: `10`): Intervalo de verificación en segundos
- **`tolerance`** (predeterminado: `0.18`): Tolerancia de coincidencia de color
  - Aumentar si cambia el tema/brillo (probar `0.22` ~ `0.28`)
  - Valores más bajos = coincidencia más estricta
  - Valores más altos = coincidencia más permisiva
- **`showClickAlert`** (predeterminado: `false`): Mostrar alerta cada vez que se realiza un clic
- **`rx`, `ry`**: Posición relativa del botón de reintento (0.0 a 1.0)
- **`expected`**: Valores de color RGB esperados (0.0 a 1.0)

### Solución de Problemas

**Problema**: La herramienta no hace clic en el botón de reintento
- **Solución**: Recalibrar con `Cmd + Ctrl + K` cuando el botón de reintento sea visible
- Verificar que el valor de tolerancia sea apropiado para su tema

**Problema**: La herramienta hace clic en la posición incorrecta
- **Solución**: Recalibrar con el mouse posicionado en el centro exacto del botón de reintento

**Problema**: La herramienta no se inicia
- **Solución**: Verificar que Hammerspoon tenga permisos de Accesibilidad
- Verificar que el spoon esté en `~/.hammerspoon/Spoons/AntigravityAutoRetry.spoon/`

### Licencia

Licencia MIT - consulte el archivo [LICENSE](LICENSE) para más detalles.

---

## Français

### Aperçu

**AntigravityAutoRetry** est un Spoon Hammerspoon intelligent qui fournit une fonctionnalité de nouvelle tentative automatique pour Antigravity (un IDE similaire à VS Code). Il utilise la détection de couleur de pixels pour détecter intelligemment quand un bouton de nouvelle tentative est présent et cliquer automatiquement dessus. Calibrez une fois et il fonctionnera silencieusement en arrière-plan.

### Fonctionnalités

- ✅ **Détection Intelligente**: Utilise la correspondance de couleur de pixels pour détecter le bouton de nouvelle tentative
- ✅ **Fonctionnement Silencieux**: Fonctionne en arrière-plan sans interruption
- ✅ **Calibration Unique**: Configurez une fois et oubliez
- ✅ **Configurable**: Intervalle, tolérance et raccourcis ajustables
- ✅ **Non Intrusif**: Ne clique que lorsque le bouton de nouvelle tentative est réellement présent

### Installation

1. **Installer Hammerspoon** (si ce n'est pas déjà fait)
   - Télécharger depuis [hammerspoon.org](https://www.hammerspoon.org/)
   - Installer et lancer Hammerspoon

2. **Installer le Spoon**
   ```bash
   # Créer le répertoire Spoons s'il n'existe pas
   mkdir -p ~/.hammerspoon/Spoons
   
   # Copier le répertoire AntigravityAutoRetry.spoon vers Spoons
   cp -r AntigravityAutoRetry.spoon ~/.hammerspoon/Spoons/
   ```

3. **Configurer Hammerspoon**
   Ajouter à `~/.hammerspoon/init.lua`:
   ```lua
   hs.loadSpoon("AntigravityAutoRetry"):start()
   ```

4. **Recharger la Configuration de Hammerspoon**
   - Cliquer sur l'icône de la barre de menu Hammerspoon
   - Sélectionner "Reload Config"

### Permissions

Activer la permission **Accessibilité** pour Hammerspoon:

1. Ouvrir **Réglages Système** (ou Préférences Système sur les anciennes versions de macOS)
2. Aller à **Confidentialité et Sécurité** → **Accessibilité**
3. Activer **Hammerspoon**
4. Si demandé, redémarrer Hammerspoon

### Raccourcis Clavier

| Action | Raccourci | Description |
|--------|-----------|-------------|
| Activer/Désactiver | `Cmd + Ctrl + R` | Activer ou désactiver la nouvelle tentative automatique |
| Calibrer | `Cmd + Ctrl + K` | Calibrer à la position de la souris (placer la souris sur le centre du bouton Réessayer) |
| Clic de Test | `Cmd + Ctrl + P` | Déclencher manuellement un seul clic pour les tests |

### Fonctionnement de la Calibration

1. Ouvrir Antigravity et s'assurer que le bouton Réessayer est visible
2. Déplacer la souris au **centre** du bouton Réessayer
3. Appuyer sur `Cmd + Ctrl + K` pour calibrer
4. L'outil enregistrera:
   - La position relative dans la fenêtre focalisée (`rx`, `ry`)
   - La couleur du pixel à ce point (valeurs RGB `expected`)

### Configuration

La configuration est enregistrée dans: `~/.hammerspoon/AntigravityAutoRetry.json`

Vous pouvez modifier manuellement ce fichier pour ajuster les paramètres:

```json
{
  "appName": "Antigravity",
  "intervalSec": 10,
  "enabled": true,
  "rx": 0.94,
  "ry": 0.94,
  "expected": {
    "r": 0.20,
    "g": 0.55,
    "b": 0.95
  },
  "tolerance": 0.18,
  "showClickAlert": false
}
```

#### Options de Configuration

- **`intervalSec`** (par défaut: `10`): Intervalle de vérification en secondes
- **`tolerance`** (par défaut: `0.18`): Tolérance de correspondance de couleur
  - Augmenter si le thème/luminosité change (essayer `0.22` ~ `0.28`)
  - Valeurs plus basses = correspondance plus stricte
  - Valeurs plus élevées = correspondance plus permissive
- **`showClickAlert`** (par défaut: `false`): Afficher une alerte à chaque clic effectué
- **`rx`, `ry`**: Position relative du bouton de nouvelle tentative (0.0 à 1.0)
- **`expected`**: Valeurs de couleur RGB attendues (0.0 à 1.0)

### Dépannage

**Problème**: L'outil ne clique pas sur le bouton de nouvelle tentative
- **Solution**: Recalibrer avec `Cmd + Ctrl + K` lorsque le bouton de nouvelle tentative est visible
- Vérifier que la valeur de tolérance est appropriée pour votre thème

**Problème**: L'outil clique à la mauvaise position
- **Solution**: Recalibrer avec la souris positionnée exactement au centre du bouton de nouvelle tentative

**Problème**: L'outil ne démarre pas
- **Solution**: Vérifier que Hammerspoon a les permissions d'Accessibilité
- Vérifier que le spoon se trouve dans `~/.hammerspoon/Spoons/AntigravityAutoRetry.spoon/`

### Licence

Licence MIT - voir le fichier [LICENSE](LICENSE) pour plus de détails.

---

## Deutsch

### Übersicht

**AntigravityAutoRetry** ist ein intelligenter Hammerspoon Spoon, der automatische Wiederholungsfunktionalität für Antigravity (eine VS Code-ähnliche IDE) bereitstellt. Es verwendet Pixelfarbenerkennung, um intelligent zu erkennen, wann eine Wiederholungsschaltfläche vorhanden ist, und klickt automatisch darauf. Einmal kalibriert, läuft es leise im Hintergrund.

### Funktionen

- ✅ **Intelligente Erkennung**: Verwendet Pixelfarbabgleich zur Erkennung der Wiederholungsschaltfläche
- ✅ **Leiser Betrieb**: Läuft im Hintergrund ohne Unterbrechung
- ✅ **Einmalige Kalibrierung**: Einmal einrichten und vergessen
- ✅ **Konfigurierbar**: Einstellbares Intervall, Toleranz und Tastenkombinationen
- ✅ **Nicht Invasiv**: Klickt nur, wenn die Wiederholungsschaltfläche tatsächlich vorhanden ist

### Installation

1. **Hammerspoon installieren** (falls noch nicht installiert)
   - Von [hammerspoon.org](https://www.hammerspoon.org/) herunterladen
   - Hammerspoon installieren und starten

2. **Spoon installieren**
   ```bash
   # Spoons-Verzeichnis erstellen, falls es nicht existiert
   mkdir -p ~/.hammerspoon/Spoons
   
   # AntigravityAutoRetry.spoon-Verzeichnis nach Spoons kopieren
   cp -r AntigravityAutoRetry.spoon ~/.hammerspoon/Spoons/
   ```

3. **Hammerspoon konfigurieren**
   Zu `~/.hammerspoon/init.lua` hinzufügen:
   ```lua
   hs.loadSpoon("AntigravityAutoRetry"):start()
   ```

4. **Hammerspoon-Konfiguration neu laden**
   - Auf das Hammerspoon-Menüleisten-Symbol klicken
   - "Reload Config" auswählen

### Berechtigungen

**Barrierefreiheit**-Berechtigung für Hammerspoon aktivieren:

1. **Systemeinstellungen** öffnen (oder Systemeinstellungen auf älteren macOS-Versionen)
2. Zu **Datenschutz & Sicherheit** → **Barrierefreiheit** gehen
3. **Hammerspoon** aktivieren
4. Falls aufgefordert, Hammerspoon neu starten

### Tastenkombinationen

| Aktion | Tastenkombination | Beschreibung |
|--------|-------------------|--------------|
| Ein/Aus | `Cmd + Ctrl + R` | Automatische Wiederholung aktivieren oder deaktivieren |
| Kalibrieren | `Cmd + Ctrl + K` | An Mausposition kalibrieren (Maus auf Mitte der Wiederholungsschaltfläche platzieren) |
| Testklick | `Cmd + Ctrl + P` | Manuell einen einzelnen Klick zum Testen auslösen |

### Funktionsweise der Kalibrierung

1. Antigravity öffnen und sicherstellen, dass die Wiederholungsschaltfläche sichtbar ist
2. Maus zur **Mitte** der Wiederholungsschaltfläche bewegen
3. `Cmd + Ctrl + K` drücken, um zu kalibrieren
4. Das Tool speichert:
   - Die relative Position im fokussierten Fenster (`rx`, `ry`)
   - Die Pixelfarbe an diesem Punkt (`expected` RGB-Werte)

### Konfiguration

Die Konfiguration wird gespeichert unter: `~/.hammerspoon/AntigravityAutoRetry.json`

Sie können diese Datei manuell bearbeiten, um die Einstellungen anzupassen:

```json
{
  "appName": "Antigravity",
  "intervalSec": 10,
  "enabled": true,
  "rx": 0.94,
  "ry": 0.94,
  "expected": {
    "r": 0.20,
    "g": 0.55,
    "b": 0.95
  },
  "tolerance": 0.18,
  "showClickAlert": false
}
```

#### Konfigurationsoptionen

- **`intervalSec`** (Standard: `10`): Prüfintervall in Sekunden
- **`tolerance`** (Standard: `0.18`): Toleranz für Farbabgleich
  - Erhöhen, wenn sich Theme/Helligkeit ändert (versuchen Sie `0.22` ~ `0.28`)
  - Niedrigere Werte = strengerer Abgleich
  - Höhere Werte = nachsichtigerer Abgleich
- **`showClickAlert`** (Standard: `false`): Warnung bei jedem durchgeführten Klick anzeigen
- **`rx`, `ry`**: Relative Position der Wiederholungsschaltfläche (0.0 bis 1.0)
- **`expected`**: Erwartete RGB-Farbwerte (0.0 bis 1.0)

### Fehlerbehebung

**Problem**: Das Tool klickt nicht auf die Wiederholungsschaltfläche
- **Lösung**: Mit `Cmd + Ctrl + K` neu kalibrieren, wenn die Wiederholungsschaltfläche sichtbar ist
- Überprüfen, ob der Toleranzwert für Ihr Theme geeignet ist

**Problem**: Das Tool klickt an der falschen Position
- **Lösung**: Neu kalibrieren mit der Maus genau in der Mitte der Wiederholungsschaltfläche positioniert

**Problem**: Das Tool startet nicht
- **Lösung**: Überprüfen, ob Hammerspoon Barrierefreiheits-Berechtigungen hat
- Überprüfen, ob sich der Spoon in `~/.hammerspoon/Spoons/AntigravityAutoRetry.spoon/` befindet

### Lizenz

MIT-Lizenz - siehe Datei [LICENSE](LICENSE) für Details.

---

## Русский

### Обзор

**AntigravityAutoRetry** — это интеллектуальный Hammerspoon Spoon, который предоставляет функциональность автоматического повтора для Antigravity (IDE, похожего на VS Code). Он использует обнаружение цвета пикселей для интеллектуального определения, когда присутствует кнопка повтора, и автоматически нажимает на неё. Откалибруйте один раз, и он будет работать тихо в фоновом режиме.

### Возможности

- ✅ **Умное обнаружение**: Использует сопоставление цвета пикселей для обнаружения кнопки повтора
- ✅ **Тихая работа**: Работает в фоновом режиме без прерываний
- ✅ **Однократная калибровка**: Настройте один раз и забудьте
- ✅ **Настраиваемый**: Настраиваемый интервал, допуск и горячие клавиши
- ✅ **Ненавязчивый**: Нажимает только тогда, когда кнопка повтора действительно присутствует

### Установка

1. **Установить Hammerspoon** (если ещё не установлен)
   - Скачать с [hammerspoon.org](https://www.hammerspoon.org/)
   - Установить и запустить Hammerspoon

2. **Установить Spoon**
   ```bash
   # Создать директорию Spoons, если она не существует
   mkdir -p ~/.hammerspoon/Spoons
   
   # Скопировать директорию AntigravityAutoRetry.spoon в Spoons
   cp -r AntigravityAutoRetry.spoon ~/.hammerspoon/Spoons/
   ```

3. **Настроить Hammerspoon**
   Добавить в `~/.hammerspoon/init.lua`:
   ```lua
   hs.loadSpoon("AntigravityAutoRetry"):start()
   ```

4. **Перезагрузить конфигурацию Hammerspoon**
   - Нажать на иконку Hammerspoon в строке меню
   - Выбрать "Reload Config"

### Разрешения

Включить разрешение **Специальные возможности** для Hammerspoon:

1. Открыть **Настройки системы** (или Системные настройки в старых версиях macOS)
2. Перейти в **Конфиденциальность и безопасность** → **Специальные возможности**
3. Включить **Hammerspoon**
4. Если будет запрошено, перезапустить Hammerspoon

### Горячие клавиши

| Действие | Горячая клавиша | Описание |
|----------|-----------------|----------|
| Включить/Выключить | `Cmd + Ctrl + R` | Включить или отключить автоматический повтор |
| Калибровать | `Cmd + Ctrl + K` | Калибровать в позиции мыши (поместить мышь в центр кнопки Повторить) |
| Тестовый клик | `Cmd + Ctrl + P` | Вручную вызвать один клик для тестирования |

### Как работает калибровка

1. Открыть Antigravity и убедиться, что кнопка Повторить видна
2. Переместить мышь в **центр** кнопки Повторить
3. Нажать `Cmd + Ctrl + K` для калибровки
4. Инструмент сохранит:
   - Относительную позицию в сфокусированном окне (`rx`, `ry`)
   - Цвет пикселя в этой точке (значения RGB `expected`)

### Конфигурация

Конфигурация сохраняется в: `~/.hammerspoon/AntigravityAutoRetry.json`

Вы можете вручную отредактировать этот файл для настройки параметров:

```json
{
  "appName": "Antigravity",
  "intervalSec": 10,
  "enabled": true,
  "rx": 0.94,
  "ry": 0.94,
  "expected": {
    "r": 0.20,
    "g": 0.55,
    "b": 0.95
  },
  "tolerance": 0.18,
  "showClickAlert": false
}
```

#### Параметры конфигурации

- **`intervalSec`** (по умолчанию: `10`): Интервал проверки в секундах
- **`tolerance`** (по умолчанию: `0.18`): Допуск сопоставления цветов
  - Увеличить, если изменяется тема/яркость (попробовать `0.22` ~ `0.28`)
  - Меньшие значения = более строгое сопоставление
  - Большие значения = более мягкое сопоставление
- **`showClickAlert`** (по умолчанию: `false`): Показывать предупреждение при каждом выполнении клика
- **`rx`, `ry`**: Относительная позиция кнопки повтора (0.0 до 1.0)
- **`expected`**: Ожидаемые значения цвета RGB (0.0 до 1.0)

### Устранение неполадок

**Проблема**: Инструмент не нажимает на кнопку повтора
- **Решение**: Перекалибровать с помощью `Cmd + Ctrl + K`, когда кнопка повтора видна
- Проверить, что значение допуска подходит для вашей темы

**Проблема**: Инструмент нажимает в неправильной позиции
- **Решение**: Перекалибровать с мышью, расположенной точно в центре кнопки повтора

**Проблема**: Инструмент не запускается
- **Решение**: Проверить, что у Hammerspoon есть разрешения Специальных возможностей
- Убедиться, что spoon находится в `~/.hammerspoon/Spoons/AntigravityAutoRetry.spoon/`

### Лицензия

Лицензия MIT - см. файл [LICENSE](LICENSE) для подробностей.
