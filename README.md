# Unity Amber Shader

![琥珀材质效果与 Amplify 节点](docs/images/amber-preview.png)

琥珀包裹蚊子的材质实验，包含气泡、边缘光、MatCap 和环境反射。保留 Shader、Amplify 节点、模型、材质及贴图源文件。


技术点

- Amplify 节点图与生成的 Shader 一并保存，方便继续调整材质。
- 法线纹理配合边缘光和次表面散射近似，表现琥珀表面与透光感。
- 分层叠加气泡和屏幕空间纹理，参数控制颜色、缩放及强度。
- MatCap 与 CubeMap 补充表面光泽和环境反射，内部蚊子使用独立 Shader。
使用 Unity 2022.3.17f1c1，工程内含 Amplify Shader Editor 1.9.1.5。

安装 Git LFS 后下载工程。

```sh
git lfs install
git clone https://github.com/axppk/unity-amber-shader.git
cd unity-amber-shader
git lfs pull
```

Unity 导入完成后，打开 `Assets/New Scene.unity` 查看效果。
