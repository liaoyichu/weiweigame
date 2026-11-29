# ✈️ 惟惟的超级大飞机

> 为 6 岁访客"惟惟"打造的 3D 飞行模拟游戏

## 🎮 游戏介绍

这是一款专为儿童设计的 3D 飞行模拟器，玩家可以选择不同的飞机模型，在开放世界中自由飞行探索。游戏包含海边城市、山脉、机场跑道等丰富场景。

## 🚀 快速开始

### 本地运行

```bash
# 启动 HTTP 服务器
python3 server.py

# 或使用任意 HTTP 服务器
python3 -m http.server 8080
```

然后在浏览器中访问：`http://localhost:8080`

## 🎯 操作说明

### 移动端（触控）
| 控制 | 操作 |
|------|------|
| 左侧油门 | 上下拖动控制速度 |
| 右侧摇杆 | 控制飞机俯仰与滚转 |

### 桌面端（键盘）
| 按键 | 功能 |
|------|------|
| ↑ / W | 增加油门 |
| ↓ / S | 减少油门 |
| ← / A | 向左滚转 |
| → / D | 向右滚转 |
| 空格 | 抬头（起飞关键） |
| Shift | 低头 |
| F | 全屏切换 |

## ✨ 核心特性

### 飞机选择（空客 + 波音 + 麦道全系 27 款真实 3D 模型）
- **空客 Airbus（11 款）**：`A220-300`、`A300-600`、`A310`、`A318`、`A319`、`A320neo`、`A321`、`A330-300`、`A340-600`、`A350-900`、`A380-800`
- **波音 Boeing（9 款）**：`B707`、`B717 (MD-95)`、`B727`、`B737`、`B747`、`B757-200`、`B767-300`、`B777-300ER`、`B787-9 梦想客机`
- **麦道 McDonnell Douglas（6 款）**：`MD-11`、`DC-10`、`MD-90`、`MD-82`、`DC-9`、`DC-8`
- **巨型运输机（1 款）**：`An-225 梦想号`
- 所有机型按真实尺寸比例缩放（长度/翼展相对一致），支持按品牌分组筛选
- 客机模型来源（开源 / CC BY 4.0）：[FlightAirMap-3dmodels](https://github.com/Ysurac/FlightAirMap-3dmodels)、[amvlab/aircraft-models](https://github.com/amvlab/aircraft-models)、以及 Sketchfab 社区开源作者（`1883`、`gregoirebonnin`、`MHMH`、`jratanatharathorn`、`mudkipz321` 等，CC BY 4.0）

### 场景元素
- 🏙️ 海边城市与 CBD 高楼群
- 🏔️ 程序化山体（带碰撞检测）
- 🌊 海面与沙滩
- 🛣️ 机场跑道（11km，缩短版）与城市道路
- 🛫 机场设施：航站楼、登机廊桥、塔台、机库、跑道号码与进近灯
- ✈️ 来往飞机：停机坪停泊、跑道滑行与高空巡航（可相撞）
- 🏠 200+ 栋程序化建筑
- 🚗 100+ 辆移动车辆
- ☁️ 动态云层

### 飞行系统
- 真实起飞逻辑（需达到速度阈值 + 抬头）
- 跑道降落检测
- 碰撞爆炸与解体效果
- 引擎轰鸣与风声音效（Web Audio API）

### 技术亮点
- Three.js r128 3D 渲染
- InstancedMesh 性能优化
- 程序化地形生成
- 移动端触控优化
- 外部 GLB 模型加载 + 兜底机制

## 📁 项目结构

```
weiweigame/
├── index.html          # 游戏主文件（HTML + CSS + JS）
├── server.py           # Python HTTP 服务器（带 CORS）
├── lib/
│   ├── three.min.js    # Three.js 核心库
│   └── GLTFLoader.js   # GLTF 模型加载器
├── assets/
│   ├── A380.glb        # A380 飞机模型
│   ├── an225.glb       # An-225 飞机模型
│   ├── b747.glb        # B747-8 飞机模型
│   └── a330.glb        # A330-300 飞机模型
├── output/             # 自动化测试截图输出
└── progress.md         # 开发进度日志
```

## 🛠️ 开发调试

### 调试接口

游戏暴露了以下全局调试接口：

```javascript
// 重置飞行状态
window.__debugFlight.resetFlightState()

// 设置飞机状态
window.__debugFlight.setPlaneState(x, y, z, vx, vy, vz)

// 选择飞机
window.__debugFlight.selectPlane('a380' | 'an225')

// 检查模型加载中
window.__debugFlight.isPlaneLoading()

// 采样建筑
window.__debugFlight.sampleBuilding(index)

// 采样山体
window.__debugFlight.sampleMountain(index)
```

### 状态输出

```javascript
// 获取游戏状态文本
const state = window.render_game_to_text()
console.log(state)
```

## 🧪 测试验证

使用 Playwright 进行自动化测试：

```bash
# 基础状态验证
npx playwright screenshot --viewport-size 1280,720 http://localhost:8080 output/screenshot.png

# 移动端仿真
npx playwright screenshot --viewport-size 390,844 --device-scale-factor 3 http://localhost:8080 output/mobile.png
```

## 📝 开发日志

详细开发记录请参阅 [progress.md](progress.md)

## 🎨 适配说明

- **移动端优先**：触控摇杆/油门针对手机优化
- **响应式设计**：支持各种屏幕尺寸
- **性能优化**：像素比限制 1.75，InstancedMesh 减少 Draw Call
- **兼容性**：支持 Three.js r128+

## ⚠️ 注意事项

1. 需要 HTTP 服务器运行（不能直接打开 HTML 文件）
2. 建议使用现代浏览器（Chrome/Edge/Safari）
3. 移动端建议使用 Safari 或 Chrome
4. 外部模型加载需要网络连接

---

**为惟惟打造** 🎈 祝飞行愉快！
