# 🕐 工时日历 - Punch Power

一个本地化的工时记录与管理系统，支持**自动获取电脑开机时间**作为上班打卡时间。

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![Platform](https://img.shields.io/badge/platform-Windows-lightgrey.svg)

## ✨ 功能特点

- 📅 **日历视图**：直观展示每月工时记录
- ⏰ **自动打卡**：开机时自动获取系统启动时间，填入上班打卡
- 📊 **工时统计**：日均、周均、月度工时自动计算
- 🎯 **达标提醒**：实时显示当日/本周是否达标
- 🏖️ **请假标记**：支持半天/全天请假，不计入平均工时
- 📆 **节假日内置**：2026年法定节假日及调休已配置
- 💾 **本地存储**：数据保存在浏览器 localStorage，隐私安全
- 📤 **CSV导出**：支持导出月度数据

## 🚀 快速开始

### 方式一：直接使用（手动录入）

直接用浏览器打开 `punch-2 (1).html` 即可使用，点击日期录入上下班时间。

### 方式二：开机自动打卡（推荐）

#### 1. 安装开机启动

双击运行 `install-startup.bat`，按提示完成安装。

#### 2. 使用流程

```
电脑开机
    ↓
系统自动运行脚本，获取开机时间
    ↓
自动打开打卡网页，填入上班时间
    ↓
下班时手动打开网页，录入下班时间
```

#### 3. 卸载

双击运行 `uninstall-startup.bat` 即可移除开机启动。

## 📁 文件说明

| 文件 | 说明 |
|------|------|
| `punch-2 (1).html` | 主程序，用浏览器打开即可使用 |
| `startup-punch.ps1` | PowerShell 脚本，获取开机时间并启动网页 |
| `install-startup.bat` | 安装开机自动启动 |
| `uninstall-startup.bat` | 卸载开机自动启动 |
| `test-startup.bat` | 测试脚本是否正常工作 |
| `create-shortcut.ps1` | 创建启动快捷方式的辅助脚本 |
| `launcher.html` | 临时启动页（运行时自动生成） |

## ⚙️ 配置说明

### 调整打卡时间偏移

如果打卡时间与开机时间有固定时差，编辑 `startup-punch.ps1` 第5行：

```powershell
$offsetMinutes = 3  # 开机时间减去的分钟数
```

### 修改工时目标

打开网页后点击右上角「设置」按钮，可调整：
- **日达标小时数**（默认 9 小时）
- **默认休息时间**（默认 60 分钟）

### 上班/下班时间范围

默认限制：
- 上班打卡：08:30 - 10:00
- 下班打卡：18:00 - 22:00

如需修改，编辑 `punch-2 (1).html` 中的：

```javascript
const RANGE_IN  = { min: "08:30", max: "10:00" };
const RANGE_OUT = { min: "18:00", max: "22:00" };
```

### 添加公司特殊假期

编辑 `punch-2 (1).html` 中的 `CUSTOM_DAYS` 对象：

```javascript
const CUSTOM_DAYS = {
  "2026-12-31": { type: "holiday", name: "公司年假" },
  "2026-01-02": { type: "work", name: "补班" },
};
```

## 📸 界面预览

- 深色主题，护眼设计
- 响应式布局，支持移动端
- 日历格子显示工时、状态徽章
- 周统计列显示本周汇总

## 🔒 隐私说明

- 所有数据仅保存在**本地浏览器**中
- 不上传任何数据到服务器
- 不需要登录或注册
- 清除浏览器数据会导致记录丢失，请定期使用「导出CSV」备份

## 💻 系统要求

- **操作系统**：Windows 10 / 11
- **浏览器**：Chrome / Edge / Firefox（推荐 Chrome 或 Edge）
- **PowerShell**：5.1 或更高版本（Windows 10 自带）

## 📝 更新日志

### v1.0.0
- 初始版本
- 支持开机自动获取系统启动时间
- 日历视图与工时统计
- 请假标记功能
- CSV 导出

## 📄 许可证

本项目采用 [MIT 许可证](LICENSE) 开源。

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

---

**Made with ❤️ for better work-life balance**

