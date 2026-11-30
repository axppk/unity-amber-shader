# Unity Amber Shader

![Unity 编辑器中的琥珀材质效果与 Amplify 节点](docs/images/amber-preview.png)

琥珀与内部蚊子的 Unity 材质实验。琥珀 Shader 包含边缘光、次表面散射近似、气泡、MatCap、环境反射和屏幕空间纹理参数。两个 Shader 都保留 Amplify Shader Editor 的节点数据。

本仓库保存 2026-11-30 从本地工程复制的归档快照。

使用 Unity 2022.3.17f1c1 打开仓库根目录。工程的包配置包含 URP 14.0.9，Shader 文件头记录的生成器为 Amplify Shader Editor 1.9.1.5。归档保留原有管线和资源配置。

先安装 Git LFS，再克隆仓库并下载大文件。

```sh
git lfs install
git clone https://github.com/axppk/unity-amber-shader.git
cd unity-amber-shader
git lfs pull
```

等待 Unity 导入结束后，打开 `Assets/New Scene.unity` 查看上方截图对应的琥珀效果。原工程构建设置中启用的 `Assets/Scenes/SampleScene.unity` 也一并保留。

- `Assets/User/Shader` 保存琥珀、蚊子 Shader 和展示材质。
- `Assets/User/Amber` 保存模型、贴图、PSD 和环境图。
- `Assets/AmplifyShaderEditor` 保存原工程使用的编辑器插件与示例。
- `Packages` 和 `ProjectSettings` 保存依赖版本及项目设置。

PSD、FBX、EXR 和 Unity 资源包使用 Git LFS，`.meta` 文件随资源一起保存。

这是包含第三方资源的私有工程备份。Amplify Shader Editor、`Mosquito in Amber` 模型和贴图各自沿用原作者的许可。原目录未附模型的完整来源链接和授权文本，来源信息有待补充。日后开放仓库前应逐项确认可分发范围。

归档准备时，2351 个原工程文件与本地副本逐一进行 SHA-256 比较，内容一致。文本扫描未发现常见格式的访问令牌或私钥。

首次上传后，已从 GitHub 重新获取 Git 提交和全部 34 个 LFS 对象。LFS 对象通过 GitHub 官方接口下载，逐项 SHA-256 校验及 `git lfs fsck` 均通过，重新检出的工作目录干净。普通 Git LFS 回下载在本机网络下出现等待和超时，后续下载也可能需要检查代理设置。

2026-11-30，项目作者使用 Unity 2022.3.17f1c1 正常打开原工程，并提供本页截图，确认琥珀效果与 Amplify 节点可以显示。截图对应 `New Scene` 场景。

同日自动化检查测试副本时，在 Package Manager 初始化阶段遇到 `The "path" argument must be of type string. Received undefined`。这一记录反映本次批处理检查的限制；重新克隆副本的编辑器显示效果仍待验证。

工程包配置包含 URP，两个生成的 Shader 保留内置管线的 include。复用时可参考归档设置及作者截图中的 Legacy/Unlit 节点配置。
