# Windows 运行说明

## 1. 前置要求
- Windows 10/11
- Python 3.10 或 3.11（必须是 64 位，安装时勾选 `Add Python to PATH`）

## 2. 第一次使用（只需一次）
- 双击 `install_windows.bat`
- 该步骤会：
  - 创建虚拟环境 `backend/.venv`
  - 安装 `backend/requirements.txt` 中依赖

## 3. 日常启动（不再重复装依赖）
- 双击 `start_windows.bat`
- 默认端口 `8000`，若被占用会自动切换到 `8010/8080/8899`
- 启动后会自动打开对应地址
- 若启动失败，不会再直接“闪退”，请查看：
  - `logs/backend_start.log`
  - 标题为 `NanshaAI Backend` 的窗口

## 4. 兼容入口
- `run_windows.bat` 仍可用：
  - 若环境不存在或损坏，会先调用 `install_windows.bat`
  - 然后调用 `start_windows.bat`

## 5. 停止服务
- 关闭标题为 `NanshaAI Backend` 的命令行窗口即可

## 6. 说明
- 前端为打包产物，由后端静态托管
- 知识库目录：`backend/data/kb/`
- 新增知识库文件后，重启后端生效
- 若安装依赖时报 `Pillow`、`numpy`、`onnxruntime` 等版本不兼容，通常是因为电脑上装的是 Python 3.12+/3.13 或 32 位 Python，请改装 3.10/3.11 64 位版本

## 7. 配置
- 本地模型配置可放在：
  - 环境变量
  - `backend/.env`（本地自用，不要上传 GitHub）
- 示例文件：
  - `backend/.env.example`

## 8. 上传 GitHub
- 不要直接上传当前工作目录中的运行产物和业务资料
- 先运行：
  - `prepare_github_package.bat`
- 再上传生成的干净副本
- 详细说明见：
  - `GITHUB_PUBLISHING.md`
