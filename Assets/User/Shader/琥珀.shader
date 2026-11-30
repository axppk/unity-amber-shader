// Made with Amplify Shader Editor v1.9.1.5
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "琥珀"
{
	Properties
	{
		[Header(Rim)]_N_Amber2("N_Amber2", 2D) = "bump" {}
		_Height("Height", Float) = 0.9
		_Sacle("Sacle", Float) = 1
		_Rim_Color("Rim_Color", Color) = (0.7075472,0.6005407,0.3437611,0)
		[Header(SSS)]_N_Amber1("N_Amber1", 2D) = "bump" {}
		_SSS_Normal_Strength("SSS_Normal_Strength", Range( 0 , 1)) = 0
		_SSS_Color("SSS_Color", Color) = (0.8588236,0.5254902,0.2156863,1)
		_SSS_Exp("SSS_Exp", Float) = 2
		_SSS_Strength("SSS_Strength", Float) = 1
		[Header(Bubble)]_D_Bubble("D_Bubble", 2D) = "white" {}
		_Height1("Height", Float) = 0.8
		_Sacle1("Sacle", Float) = 1.9
		_Strength1("Strength", Float) = 0
		_Bubble_Color("Bubble_Color", Color) = (0.9528302,0.763147,0,0)
		[Header(BaseColor)]_M_Amber("M_Amber", 2D) = "white" {}
		_Noise_Color("Noise_Color", Color) = (0,0,0,0)
		_Noise_Color_2("Noise_Color_2", Color) = (1,1,1,0)
		_Base_Color("Base_Color", Color) = (0.990566,0.7568887,0.135502,0)
		[Header(Lambert)]_Lambert_Color("Lambert_Color", Color) = (1,0.6428059,0,0)
		[Header(Specular)]_N_Amber3("N_Amber3", 2D) = "bump" {}
		_Normal_Strength("Normal_Strength", Range( 0 , 1)) = 0
		_Power_Strength("Power_Strength", Vector) = (1,5,0,0)
		_Specular_Color("Specular_Color", Color) = (1,1,1,0)
		[Header(MatCap)]_AmberMatCap("AmberMatCap", 2D) = "white" {}
		_MatCap_Color("MatCap_Color", Color) = (0.990566,0.7568887,0.135502,0)
		[Header(CubeMap)]_AmbertCubeMap("AmbertCubeMap", CUBE) = "white" {}
		_CubeMap_Strength("CubeMap_Strength", Float) = 0
		[Header(ScreenTex)]_D_Bubble2("D_Bubble2", 2D) = "white" {}
		_ScreenUV_Strength("ScreenUV_Strength", Range( 0 , 1)) = 0.5
		_ScreenUV_Scale("ScreenUV_Scale", Float) = 0.4
		_ScreenTex_Color("ScreenTex_Color", Color) = (0.9528302,0.763147,0,0)
		_Strength("Strength", Float) = 0
		[HideInInspector] _texcoord( "", 2D ) = "white" {}

	}
	
	SubShader
	{
		
		
		Tags { "RenderType"="Opaque" }
	LOD 100

		CGINCLUDE
		#pragma target 3.0
		ENDCG
		Blend Off
		AlphaToMask Off
		Cull Back
		ColorMask RGBA
		ZWrite On
		ZTest LEqual
		Offset 0 , 0
		
		
		
		Pass
		{
			Name "Unlit"

			CGPROGRAM

			

			#ifndef UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX
			//only defining to not throw compilation error over Unity 5.5
			#define UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input)
			#endif
			#pragma vertex vert
			#pragma fragment frag
			#pragma multi_compile_instancing
			#include "UnityCG.cginc"
			#include "UnityStandardBRDF.cginc"
			#include "Lighting.cginc"
			#include "AutoLight.cginc"
			#define ASE_NEEDS_FRAG_WORLD_POSITION


			struct appdata
			{
				float4 vertex : POSITION;
				float4 color : COLOR;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_tangent : TANGENT;
				float3 ase_normal : NORMAL;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};
			
			struct v2f
			{
				float4 vertex : SV_POSITION;
				#ifdef ASE_NEEDS_FRAG_WORLD_POSITION
				float3 worldPos : TEXCOORD0;
				#endif
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				float4 ase_texcoord5 : TEXCOORD5;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			//This is a late directive
			
			uniform float4 _Noise_Color;
			uniform float4 _Noise_Color_2;
			uniform sampler2D _M_Amber;
			uniform float _Height;
			uniform float _Sacle;
			uniform float4 _Base_Color;
			uniform sampler2D _D_Bubble;
			uniform float _Height1;
			uniform float _Sacle1;
			uniform float4 _Bubble_Color;
			uniform float _Strength1;
			uniform float4 _Lambert_Color;
			uniform sampler2D _N_Amber2;
			uniform float4 _Rim_Color;
			uniform sampler2D _AmberMatCap;
			uniform float4 _MatCap_Color;
			uniform sampler2D _D_Bubble2;
			uniform float _ScreenUV_Strength;
			uniform float _ScreenUV_Scale;
			uniform float4 _ScreenTex_Color;
			uniform float _Strength;
			uniform sampler2D _N_Amber3;
			uniform float4 _N_Amber3_ST;
			uniform float _Normal_Strength;
			uniform float2 _Power_Strength;
			uniform float4 _Specular_Color;
			uniform sampler2D _N_Amber1;
			uniform float4 _N_Amber1_ST;
			uniform float _SSS_Normal_Strength;
			uniform float _SSS_Exp;
			uniform float _SSS_Strength;
			uniform float4 _SSS_Color;
			uniform samplerCUBE _AmbertCubeMap;
			uniform float _CubeMap_Strength;
			inline float4 ASE_ComputeGrabScreenPos( float4 pos )
			{
				#if UNITY_UV_STARTS_AT_TOP
				float scale = -1.0;
				#else
				float scale = 1.0;
				#endif
				float4 o = pos;
				o.y = pos.w * 0.5f;
				o.y = ( pos.y - o.y ) * _ProjectionParams.x * scale + o.y;
				return o;
			}
			

			
			v2f vert ( appdata v )
			{
				v2f o;
				UNITY_SETUP_INSTANCE_ID(v);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);
				UNITY_TRANSFER_INSTANCE_ID(v, o);

				float3 ase_worldTangent = UnityObjectToWorldDir(v.ase_tangent);
				o.ase_texcoord2.xyz = ase_worldTangent;
				float3 ase_worldNormal = UnityObjectToWorldNormal(v.ase_normal);
				o.ase_texcoord3.xyz = ase_worldNormal;
				float ase_vertexTangentSign = v.ase_tangent.w * ( unity_WorldTransformParams.w >= 0.0 ? 1.0 : -1.0 );
				float3 ase_worldBitangent = cross( ase_worldNormal, ase_worldTangent ) * ase_vertexTangentSign;
				o.ase_texcoord4.xyz = ase_worldBitangent;
				float4 ase_clipPos = UnityObjectToClipPos(v.vertex);
				float4 screenPos = ComputeScreenPos(ase_clipPos);
				o.ase_texcoord5 = screenPos;
				
				o.ase_texcoord1.xyz = v.ase_texcoord.xyz;
				
				//setting value to unused interpolator channels and avoid initialization warnings
				o.ase_texcoord1.w = 0;
				o.ase_texcoord2.w = 0;
				o.ase_texcoord3.w = 0;
				o.ase_texcoord4.w = 0;
				float3 vertexValue = float3(0, 0, 0);
				#if ASE_ABSOLUTE_VERTEX_POS
				vertexValue = v.vertex.xyz;
				#endif
				vertexValue = vertexValue;
				#if ASE_ABSOLUTE_VERTEX_POS
				v.vertex.xyz = vertexValue;
				#else
				v.vertex.xyz += vertexValue;
				#endif
				o.vertex = UnityObjectToClipPos(v.vertex);

				#ifdef ASE_NEEDS_FRAG_WORLD_POSITION
				o.worldPos = mul(unity_ObjectToWorld, v.vertex).xyz;
				#endif
				return o;
			}
			
			fixed4 frag (v2f i ) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID(i);
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(i);
				fixed4 finalColor;
				#ifdef ASE_NEEDS_FRAG_WORLD_POSITION
				float3 WorldPosition = i.worldPos;
				#endif
				float2 texCoord29 = i.ase_texcoord1.xyz.xy * float2( 1,1 ) + float2( 0,0 );
				float3 ase_worldTangent = i.ase_texcoord2.xyz;
				float3 ase_worldNormal = i.ase_texcoord3.xyz;
				float3 ase_worldBitangent = i.ase_texcoord4.xyz;
				float3 tanToWorld0 = float3( ase_worldTangent.x, ase_worldBitangent.x, ase_worldNormal.x );
				float3 tanToWorld1 = float3( ase_worldTangent.y, ase_worldBitangent.y, ase_worldNormal.y );
				float3 tanToWorld2 = float3( ase_worldTangent.z, ase_worldBitangent.z, ase_worldNormal.z );
				float3 ase_worldViewDir = UnityWorldSpaceViewDir(WorldPosition);
				ase_worldViewDir = normalize(ase_worldViewDir);
				float3 ase_tanViewDir =  tanToWorld0 * ase_worldViewDir.x + tanToWorld1 * ase_worldViewDir.y  + tanToWorld2 * ase_worldViewDir.z;
				ase_tanViewDir = Unity_SafeNormalize( ase_tanViewDir );
				float2 Offset30 = ( ( _Height - 1 ) * ase_tanViewDir.xy * _Sacle ) + texCoord29;
				float2 ParallaxUV35 = Offset30;
				float4 lerpResult96 = lerp( _Noise_Color , _Noise_Color_2 , tex2D( _M_Amber, ParallaxUV35 ).g);
				float4 Base_Color101 = ( lerpResult96 * _Base_Color );
				float2 texCoord79 = i.ase_texcoord1.xyz.xy * float2( 1,1 ) + float2( 0,0 );
				float2 Offset78 = ( ( _Height1 - 1 ) * ase_tanViewDir.xy * _Sacle1 ) + ( texCoord79 * 4.0 );
				float2 BubbleParallaxUV80 = Offset78;
				float4 Bubble92 = ( ( tex2D( _D_Bubble, BubbleParallaxUV80 ).r * _Bubble_Color ) * _Strength1 );
				float3 worldSpaceLightDir = UnityWorldSpaceLightDir(WorldPosition);
				float dotResult15 = dot( ase_worldNormal , worldSpaceLightDir );
				float temp_output_16_0 = saturate( dotResult15 );
				float4 Diffuse25 = ( temp_output_16_0 * _Lambert_Color );
				float3 tanNormal39 = UnpackNormal( tex2D( _N_Amber2, ParallaxUV35 ) );
				float3 worldNormal39 = float3(dot(tanToWorld0,tanNormal39), dot(tanToWorld1,tanNormal39), dot(tanToWorld2,tanNormal39));
				float fresnelNdotV40 = dot( worldNormal39, ase_worldViewDir );
				float fresnelNode40 = ( 0.0 + 1.0 * pow( 1.0 - fresnelNdotV40, 5.0 ) );
				float4 Fresnel_Rim38 = ( fresnelNode40 * _Rim_Color );
				float3 worldToViewDir136 = mul( UNITY_MATRIX_V, float4( ase_worldNormal, 0 ) ).xyz;
				float4 MatCap143 = ( tex2D( _AmberMatCap, ( ( worldToViewDir136 * 0.5 ) + 0.5 ).xy ) * _MatCap_Color );
				float2 texCoord159 = i.ase_texcoord1.xyz.xy * float2( 1,1 ) + float2( 0,0 );
				float4 screenPos = i.ase_texcoord5;
				float4 ase_grabScreenPos = ASE_ComputeGrabScreenPos( screenPos );
				float4 ase_grabScreenPosNorm = ase_grabScreenPos / ase_grabScreenPos.w;
				float4 lerpResult160 = lerp( float4( texCoord159, 0.0 , 0.0 ) , ase_grabScreenPosNorm , _ScreenUV_Strength);
				float4 ScreenTex168 = ( ( tex2D( _D_Bubble2, ( lerpResult160 * _ScreenUV_Scale ).xy ).r * _ScreenTex_Color ) * _Strength );
				float2 uv_N_Amber3 = i.ase_texcoord1.xyz.xy * _N_Amber3_ST.xy + _N_Amber3_ST.zw;
				float3 tanNormal105 = UnpackNormal( tex2D( _N_Amber3, uv_N_Amber3 ) );
				float3 worldNormal105 = float3(dot(tanToWorld0,tanNormal105), dot(tanToWorld1,tanNormal105), dot(tanToWorld2,tanNormal105));
				float3 lerpResult107 = lerp( ase_worldNormal , worldNormal105 , _Normal_Strength);
				ase_worldViewDir = Unity_SafeNormalize( ase_worldViewDir );
				float3 normalizeResult118 = normalize( ( worldSpaceLightDir + ase_worldViewDir ) );
				float dotResult120 = dot( lerpResult107 , normalizeResult118 );
				float Lambert_NL103 = temp_output_16_0;
				float4 Specular132 = ( ( pow( saturate( dotResult120 ) , _Power_Strength.x ) * _Power_Strength.y ) * _Specular_Color * Lambert_NL103 );
				float2 uv_N_Amber1 = i.ase_texcoord1.xyz.xy * _N_Amber1_ST.xy + _N_Amber1_ST.zw;
				float3 tanNormal57 = UnpackNormal( tex2D( _N_Amber1, uv_N_Amber1 ) );
				float3 worldNormal57 = float3(dot(tanToWorld0,tanNormal57), dot(tanToWorld1,tanNormal57), dot(tanToWorld2,tanNormal57));
				float3 lerpResult59 = lerp( worldNormal57 , worldSpaceLightDir , _SSS_Normal_Strength);
				float dotResult67 = dot( -saturate( lerpResult59 ) , ase_worldViewDir );
				float4 SSS198 = ( ( pow( saturate( dotResult67 ) , _SSS_Exp ) * _SSS_Strength ) * _SSS_Color );
				float4 texCUBENode145 = texCUBE( _AmbertCubeMap, reflect( -ase_worldViewDir , ase_worldNormal ) );
				float fresnelNdotV155 = dot( ase_worldNormal, ase_worldViewDir );
				float fresnelNode155 = ( 0.0 + 1.0 * pow( 1.0 - fresnelNdotV155, 5.0 ) );
				float4 CubeMap201 = ( ( texCUBENode145 * texCUBENode145 ) * fresnelNode155 * _CubeMap_Strength );
				
				
				finalColor = ( Base_Color101 + Bubble92 + Diffuse25 + Fresnel_Rim38 + MatCap143 + ScreenTex168 + Specular132 + SSS198 + CubeMap201 );
				return finalColor;
			}
			ENDCG
		}
	}
	CustomEditor "ASEMaterialInspector"
	
	Fallback Off
}
/*ASEBEGIN
Version=19105
Node;AmplifyShaderEditor.CommentaryNode;202;-548.8765,3129.764;Inherit;False;1617.232;544.436;CubeMap;10;154;145;152;153;155;151;149;146;148;201;;1,1,1,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;199;-546.7678,-409.5158;Inherit;False;2438.45;505.6967;SSS次表面透射效果;17;57;58;59;60;61;65;67;68;75;69;70;71;62;73;74;64;198;;1,1,1,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;187;-551.7922,4242.021;Inherit;False;2117.891;714.3394;ScreenGrab;14;172;171;174;170;185;177;178;179;176;182;183;184;180;186;;1,1,1,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;169;-548.5852,3693.483;Inherit;False;1897.887;526;ScreenTex;12;204;205;168;165;162;164;167;166;163;161;160;159;;1,1,1,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;144;-556.7094,2596.12;Inherit;False;1744.69;475.0356;MatCap;9;134;136;137;139;138;135;140;142;143;;1,1,1,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;133;-550.2941,1807.117;Inherit;False;2052.22;762.4805;BlinPhong高光;18;121;107;105;106;109;113;115;120;122;123;124;127;128;129;126;131;112;132;;1,1,1,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;121;-14.94737,2279.013;Inherit;False;232;161;半角向量;1;118;;1,1,1,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;104;-548.2589,1294.822;Inherit;False;1133.455;467.7388;Lambert漫反射;8;15;16;19;23;25;12;13;103;;1,1,1,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;102;-550.1625,607.4977;Inherit;False;1311.404;662.913;Base_Color琥珀基础色;8;94;95;96;98;97;99;100;101;;1,1,1,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;93;-547.5656,114.6263;Inherit;False;1307.819;484.7992;Bubble视差气泡;7;92;207;206;88;90;87;89;;1,1,1,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;86;-1498.7,-332;Inherit;False;916.9999;609;Bubble_Parallax视差UV;8;84;78;80;79;85;82;81;83;;1,1,1,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;56;-548.7712,-916.0748;Inherit;False;1509.418;465.2765;Fresnel边缘光;7;38;55;54;40;39;37;36;;1,1,1,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;53;-1497.25,-912.6887;Inherit;False;844.3861;544;Parallax视差UV;6;30;29;34;35;32;31;;1,1,1,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;52;-540.7311,-1389.767;Inherit;False;1186.061;439.8477;Fresnel边缘光函数;8;41;42;43;44;47;50;46;49;;1,1,1,1;0;0
Node;AmplifyShaderEditor.WorldNormalVector;41;-490.7311,-1339.767;Inherit;False;False;1;0;FLOAT3;0,0,1;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.ViewDirInputsCoordNode;42;-478.7513,-1188.919;Inherit;False;World;False;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.DotProductOpNode;43;-208.7514,-1268.919;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;44;-37.75132,-1253.919;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.OneMinusNode;47;105.2486,-1203.919;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;36;-490.7712,-844.0748;Inherit;False;35;ParallaxUV;1;0;OBJECT;;False;1;FLOAT2;0
Node;AmplifyShaderEditor.WorldNormalVector;39;63.24048,-860.1182;Inherit;False;False;1;0;FLOAT3;0,0,1;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.FresnelNode;40;310.2405,-859.1182;Inherit;False;Standard;WorldNormal;ViewDir;False;False;5;0;FLOAT3;0,0,1;False;4;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;1;False;3;FLOAT;5;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;54;583.2964,-857.8571;Inherit;False;2;2;0;FLOAT;0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.ParallaxMappingNode;30;-1174.863,-857.6887;Inherit;False;Normal;4;0;FLOAT2;0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT3;0,0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;35;-885.8639,-862.6887;Inherit;False;ParallaxUV;-1;True;1;0;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.ViewDirInputsCoordNode;34;-1436.863,-556.6887;Inherit;False;Tangent;True;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;84;-1205.7,-278;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.ParallaxMappingNode;78;-1061.7,-278;Inherit;False;Normal;4;0;FLOAT2;0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT3;0,0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;80;-817.7,-277;Inherit;False;BubbleParallaxUV;-1;True;1;0;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;81;-1389.7,3;Inherit;False;Property;_Sacle1;Sacle;11;0;Create;True;0;0;0;False;0;False;1.9;1.9;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;89;138.9772,193.8055;Inherit;False;2;2;0;FLOAT;0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;87;-497.5656,186.9037;Inherit;False;80;BubbleParallaxUV;1;0;OBJECT;;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;38;742.1658,-861.4495;Inherit;False;Fresnel_Rim;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;95;-500.1625,680.6689;Inherit;False;35;ParallaxUV;1;0;OBJECT;;False;1;FLOAT2;0
Node;AmplifyShaderEditor.LerpOp;96;143.6932,742.4106;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;101;528.2411,739.623;Inherit;False;Base_Color;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;99;358.6932,740.4106;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.ColorNode;98;-154.3068,1058.411;Inherit;False;Property;_Noise_Color_2;Noise_Color_2;16;0;Create;True;0;0;0;False;0;False;1,1,1,0;1,1,1,0;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.ColorNode;97;-157.3068,871.4106;Inherit;False;Property;_Noise_Color;Noise_Color;15;0;Create;True;0;0;0;False;0;False;0,0,0,0;0.3207546,0.3200338,0.3192416,0;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.DotProductOpNode;15;-200.2591,1421.184;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;19;158.1094,1427.56;Inherit;False;2;2;0;FLOAT;0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.PowerNode;50;305.3301,-1203.452;Inherit;False;False;2;0;FLOAT;0;False;1;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;49;481.2487,-1201.919;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;107;146.1552,1909.932;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.WorldNormalVector;105;-126.0297,1857.117;Inherit;False;False;1;0;FLOAT3;0,0,1;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.WorldNormalVector;106;-123.9004,2017.585;Inherit;False;False;1;0;FLOAT3;0,0,1;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.RangedFloatNode;109;-210.2467,2173.864;Inherit;False;Property;_Normal_Strength;Normal_Strength;20;0;Create;True;0;0;0;False;0;False;0;0.984;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;115;-135.9473,2325.013;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.NormalizeNode;118;35.05263,2329.013;Inherit;False;False;1;0;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;120;408.0526,1931.013;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;122;611.053,1938.013;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.PowerNode;123;759.053,1938.013;Inherit;False;False;2;0;FLOAT;0;False;1;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;124;928.053,1935.013;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;127;1100.456,1934.63;Inherit;False;3;3;0;FLOAT;0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;128;889.7141,2244.449;Inherit;False;103;Lambert_NL;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.Vector2Node;126;538.4557,2046.63;Inherit;False;Property;_Power_Strength;Power_Strength;21;0;Create;True;0;0;0;False;0;False;1,5;65,0.5;0;3;FLOAT2;0;FLOAT;1;FLOAT;2
Node;AmplifyShaderEditor.RegisterLocalVarNode;132;1268.926,1931.945;Inherit;False;Specular;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.WorldSpaceLightDirHlpNode;113;-474.9473,2232.013;Inherit;False;False;1;0;FLOAT;0;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.ColorNode;129;855.1287,2046.943;Inherit;False;Property;_Specular_Color;Specular_Color;22;0;Create;True;0;0;0;False;0;False;1,1,1,0;1,1,1,0;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.ColorNode;100;113.6932,920.4106;Inherit;False;Property;_Base_Color;Base_Color;17;0;Create;True;0;0;0;False;0;False;0.990566,0.7568887,0.135502,0;1,0.7944628,0,0;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.TransformDirectionNode;136;-267.9624,2661.906;Inherit;False;World;View;False;Fast;False;1;0;FLOAT3;0,0,0;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;137;-16.9624,2687.906;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleAddOpNode;138;142.0376,2694.906;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;140;792.5196,2677.397;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;143;954.981,2677.156;Inherit;False;MatCap;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.ViewDirInputsCoordNode;112;-417.9066,2381.597;Inherit;False;World;True;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SaturateNode;16;-32.06793,1424.639;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.WorldNormalVector;134;-506.7094,2646.12;Inherit;False;False;1;0;FLOAT3;0,0,1;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.TextureCoordinatesNode;29;-1447.25,-860.396;Inherit;False;0;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.ColorNode;90;-157.1984,384.4255;Inherit;False;Property;_Bubble_Color;Bubble_Color;13;0;Create;True;0;0;0;False;0;False;0.9528302,0.763147,0,0;0.95283,0.763147,0,0;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.TextureCoordinatesNode;159;-465.585,3743.483;Inherit;False;0;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.LerpOp;160;-188.5852,3813.483;Inherit;False;3;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.GrabScreenPosition;161;-464.585,3882.483;Inherit;False;0;0;5;FLOAT4;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;163;48.41482,3812.483;Inherit;False;2;2;0;FLOAT4;0,0,0,0;False;1;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;166;654.6844,3823.144;Inherit;False;2;2;0;FLOAT;0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.ColorNode;167;327.9023,3991.61;Inherit;False;Property;_ScreenTex_Color;ScreenTex_Color;30;0;Create;True;0;0;0;False;0;False;0.9528302,0.763147,0,0;0.95283,0.763147,0,0;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;164;-180.5852,4097.483;Inherit;False;Property;_ScreenUV_Scale;ScreenUV_Scale;29;0;Create;True;0;0;0;False;0;False;0.4;2.91;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;162;-498.5851,4098.483;Inherit;False;Property;_ScreenUV_Strength;ScreenUV_Strength;28;0;Create;True;0;0;0;False;0;False;0.5;0.044;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.WorldNormalVector;57;-149.8508,-350.424;Inherit;False;False;1;0;FLOAT3;0,0,1;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.WorldSpaceLightDirHlpNode;58;-189.8509,-199.4238;Inherit;False;False;1;0;FLOAT;0;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.LerpOp;59;141.016,-248.725;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SaturateNode;61;403.5684,-248.9192;Inherit;False;1;0;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.NegateNode;65;602.5683,-246.9192;Inherit;False;1;0;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;67;818.5683,-246.9192;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ViewDirInputsCoordNode;68;580.175,-167.007;Inherit;False;World;True;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SaturateNode;69;980.4869,-245.3472;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.PowerNode;70;1153.488,-237.3472;Inherit;False;False;2;0;FLOAT;0;False;1;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;71;1335.488,-229.3472;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;62;1498.969,-229.0191;Inherit;False;2;2;0;FLOAT;0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;73;978.4868,-170.3472;Inherit;False;Property;_SSS_Exp;SSS_Exp;7;0;Create;True;0;0;0;False;0;False;2;1.22;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;74;944.4867,-92.34717;Inherit;False;Property;_SSS_Strength;SSS_Strength;8;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;64;1262.069,-115.8191;Inherit;False;Property;_SSS_Color;SSS_Color;6;0;Create;True;0;0;0;False;0;False;0.8588236,0.5254902,0.2156863,1;0.8588236,0.5254902,0.2156862,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RegisterLocalVarNode;198;1658.682,-219.7449;Inherit;False;SSS;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;154;183.4891,3558.2;Inherit;False;Property;_CubeMap_Strength;CubeMap_Strength;26;0;Create;True;0;0;0;False;0;False;0;0.2;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;152;431.4332,3204.044;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;153;641.489,3217.2;Inherit;False;3;3;0;COLOR;0,0,0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.FresnelNode;155;157.4891,3383.2;Inherit;False;Standard;WorldNormal;ViewDir;False;False;5;0;FLOAT3;0,0,1;False;4;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;1;False;3;FLOAT;5;False;1;FLOAT;0
Node;AmplifyShaderEditor.ReflectOpNode;151;-101.2933,3208.197;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.WorldNormalVector;149;-453.2931,3399.197;Inherit;False;False;1;0;FLOAT3;0,0,1;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.ViewDirInputsCoordNode;146;-498.8765,3204.493;Inherit;False;World;True;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.NegateNode;148;-294.7256,3208.587;Inherit;False;1;0;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;201;836.3552,3205.847;Inherit;False;CubeMap;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;85;-1394.7,-160;Inherit;False;Constant;_Float1;Float 1;12;0;Create;True;0;0;0;False;0;False;4;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;32;-1435.863,-646.6887;Inherit;False;Property;_Sacle;Sacle;2;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.Vector2Node;46;111.2486,-1113.919;Inherit;False;Constant;_Vector0;Vector 0;4;0;Create;True;0;0;0;False;0;False;5,1;0,0;0;3;FLOAT2;0;FLOAT;1;FLOAT;2
Node;AmplifyShaderEditor.ColorNode;55;315.2964,-666.8571;Inherit;False;Property;_Rim_Color;Rim_Color;3;0;Create;True;1;Rim;0;0;False;0;False;0.7075472,0.6005407,0.3437611,0;0.7058823,0.6,0.345098,0;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SamplerNode;88;-249.1961,164.6264;Inherit;True;Property;_D_Bubble;D_Bubble;9;1;[Header];Create;True;1;Bubble;0;0;False;0;False;-1;bef699ac09e4b064ca5b7778e082d73c;bef699ac09e4b064ca5b7778e082d73c;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SamplerNode;75;-496.7678,-359.5158;Inherit;True;Property;_N_Amber1;N_Amber1;4;1;[Header];Create;True;1;SSS;0;0;False;0;False;-1;a95f8b9e5c61c1144b69751a4e7c7cf0;a95f8b9e5c61c1144b69751a4e7c7cf0;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SamplerNode;37;-227.7712,-866.0748;Inherit;True;Property;_N_Amber2;N_Amber2;0;1;[Header];Create;True;1;Rim;0;0;False;0;False;-1;fb6d18a19889d904294b8d13fbe35890;fb6d18a19889d904294b8d13fbe35890;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;82;-1390.7,-85;Inherit;False;Property;_Height1;Height;10;0;Create;True;1;;0;0;False;0;False;0.8;0.8;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;31;-1440.863,-729.6887;Inherit;False;Property;_Height;Height;1;0;Create;True;1;;0;0;False;0;False;0.9;0.9;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;60;-226.884,-43.325;Inherit;False;Property;_SSS_Normal_Strength;SSS_Normal_Strength;5;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;94;-233.0547,657.4977;Inherit;True;Property;_M_Amber;M_Amber;14;1;[Header];Create;True;1;BaseColor;0;0;False;0;False;-1;20c4c05208d9a204e9a78f91595c70f8;20c4c05208d9a204e9a78f91595c70f8;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SamplerNode;131;-500.2943,1865.033;Inherit;True;Property;_N_Amber3;N_Amber3;19;1;[Header];Create;True;1;Specular;0;0;False;0;False;-1;fb6d18a19889d904294b8d13fbe35890;fb6d18a19889d904294b8d13fbe35890;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.ColorNode;142;391.981,2859.156;Inherit;False;Property;_MatCap_Color;MatCap_Color;24;0;Create;True;0;0;0;False;0;False;0.990566,0.7568887,0.135502,0;0.990566,0.7568887,0.1355019,0;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SamplerNode;135;296.0376,2666.906;Inherit;True;Property;_AmberMatCap;AmberMatCap;23;1;[Header];Create;True;1;MatCap;0;0;False;0;False;-1;5ee8fe1dfdaca6c47bd056ebcc01bb7d;5ee8fe1dfdaca6c47bd056ebcc01bb7d;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;139;-205.9624,2830.906;Inherit;False;Constant;_Float2;Float 2;22;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;145;123.846,3179.764;Inherit;True;Property;_AmbertCubeMap;AmbertCubeMap;25;1;[Header];Create;True;1;CubeMap;0;0;False;0;False;-1;afa2498ef156cf045b52076951dac8aa;afa2498ef156cf045b52076951dac8aa;True;0;False;white;LockedToCube;False;Object;-1;Auto;Cube;8;0;SAMPLERCUBE;;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;3;FLOAT3;0,0,0;False;4;FLOAT3;0,0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SamplerNode;165;250.4512,3785.406;Inherit;True;Property;_D_Bubble2;D_Bubble2;27;1;[Header];Create;True;1;ScreenTex;0;0;False;0;False;-1;bef699ac09e4b064ca5b7778e082d73c;bef699ac09e4b064ca5b7778e082d73c;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.TextureCoordinatesNode;79;-1448.7,-282;Inherit;False;0;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.ViewDirInputsCoordNode;83;-1433.7,89;Inherit;False;Tangent;True;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.WorldNormalVector;12;-458.2588,1418.328;Inherit;False;False;1;0;FLOAT3;0,0,1;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.WorldSpaceLightDirHlpNode;13;-498.2589,1571.184;Inherit;False;False;1;0;FLOAT;0;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SimpleAddOpNode;172;900.4894,4297.45;Inherit;False;2;2;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;174;1333.099,4297.03;Inherit;False;ScreenGrab;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;185;619.6761,4484.472;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.NegateNode;178;44.52942,4546.83;Inherit;False;1;0;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RefractOpVec;179;216.208,4547.361;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.WorldNormalVector;176;-166.0375,4695.44;Inherit;False;False;1;0;FLOAT3;0,0,1;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SamplerNode;182;-501.7922,4693.361;Inherit;True;Property;_normals_exporthr;normals_exporthr;34;0;Create;True;0;0;0;False;0;False;-1;c147bf331617e04419e9c24afec71f2b;c147bf331617e04419e9c24afec71f2b;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.WorldToTangentMatrix;183;162.208,4447.361;Inherit;False;0;1;FLOAT3x3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;184;427.2083,4529.361;Inherit;False;2;2;0;FLOAT3x3;0,0,0,1,1,1,1,0,1;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;180;-157.7916,4840.361;Inherit;False;Property;_Refract_Strength;Refract_Strength;32;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;186;399.6373,4437.169;Inherit;False;Property;_Distortion_Strength;Distortion_Strength;33;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ScreenColorNode;171;1078.158,4292.266;Inherit;False;Global;_GrabScreen0;Grab Screen 0;30;0;Create;True;0;0;0;False;0;False;Object;-1;False;False;False;False;2;0;FLOAT2;0,0;False;1;FLOAT;0;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.GrabScreenPosition;170;618.535,4292.021;Inherit;False;0;0;5;FLOAT4;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.ViewDirInputsCoordNode;177;-159.621,4542.736;Inherit;False;Tangent;True;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.ColorNode;23;-138.8908,1550.561;Inherit;False;Property;_Lambert_Color;Lambert_Color;18;1;[Header];Create;True;1;Lambert;0;0;False;0;False;1,0.6428059,0,0;0.7735849,0.4310594,0.1350124,0;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.TemplateMultiPassMasterNode;11;2780.838,2416.381;Float;False;True;-1;2;ASEMaterialInspector;100;5;琥珀;0770190933193b94aaa3065e307002fa;True;Unlit;0;0;Unlit;2;False;True;0;1;False;;0;False;;0;1;False;;0;False;;True;0;False;;0;False;;False;False;False;False;False;False;False;False;False;True;0;False;;False;True;0;False;;False;True;True;True;True;True;0;False;;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;1;False;;True;3;False;;True;True;0;False;;0;False;;True;1;RenderType=Opaque=RenderType;True;2;False;0;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;0;;0;0;Standard;1;Vertex Position,InvertActionOnDeselection;1;0;0;1;True;False;;False;0
Node;AmplifyShaderEditor.SimpleAddOpNode;192;2354.221,2424.5;Inherit;False;9;9;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;COLOR;0,0,0,0;False;3;COLOR;0,0,0,0;False;4;COLOR;0,0,0,0;False;5;COLOR;0,0,0,0;False;6;COLOR;0,0,0,0;False;7;COLOR;0,0,0,0;False;8;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;103;154.1807,1344.822;Inherit;False;Lambert_NL;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;25;339.1958,1420.403;Inherit;False;Diffuse;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;190;2068.997,1813.557;Inherit;False;101;Base_Color;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;191;2073.221,2006.5;Inherit;False;92;Bubble;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;193;2070.221,2198.5;Inherit;False;25;Diffuse;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;194;2074.221,2380.5;Inherit;False;38;Fresnel_Rim;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;195;2075.221,2574.5;Inherit;False;143;MatCap;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;196;2080.221,2782.5;Inherit;False;168;ScreenTex;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;197;2089.221,2990.5;Inherit;False;132;Specular;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;200;2084.593,3197.169;Inherit;False;198;SSS;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;203;2080.077,3406.436;Inherit;False;201;CubeMap;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;205;594.1019,4041.647;Inherit;False;Property;_Strength;Strength;31;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;207;334.874,193.8552;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;92;542.2532,190.2274;Inherit;False;Bubble;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;206;143.874,322.8552;Inherit;False;Property;_Strength1;Strength;12;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;204;831.1019,3823.647;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;168;1035.302,3821.708;Inherit;False;ScreenTex;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
WireConnection;43;0;41;0
WireConnection;43;1;42;0
WireConnection;44;0;43;0
WireConnection;47;0;44;0
WireConnection;39;0;37;0
WireConnection;40;0;39;0
WireConnection;54;0;40;0
WireConnection;54;1;55;0
WireConnection;30;0;29;0
WireConnection;30;1;31;0
WireConnection;30;2;32;0
WireConnection;30;3;34;0
WireConnection;35;0;30;0
WireConnection;84;0;79;0
WireConnection;84;1;85;0
WireConnection;78;0;84;0
WireConnection;78;1;82;0
WireConnection;78;2;81;0
WireConnection;78;3;83;0
WireConnection;80;0;78;0
WireConnection;89;0;88;1
WireConnection;89;1;90;0
WireConnection;38;0;54;0
WireConnection;96;0;97;0
WireConnection;96;1;98;0
WireConnection;96;2;94;2
WireConnection;101;0;99;0
WireConnection;99;0;96;0
WireConnection;99;1;100;0
WireConnection;15;0;12;0
WireConnection;15;1;13;0
WireConnection;19;0;16;0
WireConnection;19;1;23;0
WireConnection;50;0;47;0
WireConnection;50;1;46;1
WireConnection;49;0;50;0
WireConnection;49;1;46;2
WireConnection;107;0;106;0
WireConnection;107;1;105;0
WireConnection;107;2;109;0
WireConnection;105;0;131;0
WireConnection;115;0;113;0
WireConnection;115;1;112;0
WireConnection;118;0;115;0
WireConnection;120;0;107;0
WireConnection;120;1;118;0
WireConnection;122;0;120;0
WireConnection;123;0;122;0
WireConnection;123;1;126;1
WireConnection;124;0;123;0
WireConnection;124;1;126;2
WireConnection;127;0;124;0
WireConnection;127;1;129;0
WireConnection;127;2;128;0
WireConnection;132;0;127;0
WireConnection;136;0;134;0
WireConnection;137;0;136;0
WireConnection;137;1;139;0
WireConnection;138;0;137;0
WireConnection;138;1;139;0
WireConnection;140;0;135;0
WireConnection;140;1;142;0
WireConnection;143;0;140;0
WireConnection;16;0;15;0
WireConnection;160;0;159;0
WireConnection;160;1;161;0
WireConnection;160;2;162;0
WireConnection;163;0;160;0
WireConnection;163;1;164;0
WireConnection;166;0;165;1
WireConnection;166;1;167;0
WireConnection;57;0;75;0
WireConnection;59;0;57;0
WireConnection;59;1;58;0
WireConnection;59;2;60;0
WireConnection;61;0;59;0
WireConnection;65;0;61;0
WireConnection;67;0;65;0
WireConnection;67;1;68;0
WireConnection;69;0;67;0
WireConnection;70;0;69;0
WireConnection;70;1;73;0
WireConnection;71;0;70;0
WireConnection;71;1;74;0
WireConnection;62;0;71;0
WireConnection;62;1;64;0
WireConnection;198;0;62;0
WireConnection;152;0;145;0
WireConnection;152;1;145;0
WireConnection;153;0;152;0
WireConnection;153;1;155;0
WireConnection;153;2;154;0
WireConnection;151;0;148;0
WireConnection;151;1;149;0
WireConnection;148;0;146;0
WireConnection;201;0;153;0
WireConnection;88;1;87;0
WireConnection;37;1;36;0
WireConnection;94;1;95;0
WireConnection;135;1;138;0
WireConnection;145;1;151;0
WireConnection;165;1;163;0
WireConnection;172;0;170;0
WireConnection;172;1;185;0
WireConnection;174;0;171;0
WireConnection;185;0;186;0
WireConnection;185;1;184;0
WireConnection;178;0;177;0
WireConnection;179;0;178;0
WireConnection;179;1;176;0
WireConnection;179;2;180;0
WireConnection;176;0;182;0
WireConnection;184;0;183;0
WireConnection;184;1;179;0
WireConnection;171;0;172;0
WireConnection;11;0;192;0
WireConnection;192;0;190;0
WireConnection;192;1;191;0
WireConnection;192;2;193;0
WireConnection;192;3;194;0
WireConnection;192;4;195;0
WireConnection;192;5;196;0
WireConnection;192;6;197;0
WireConnection;192;7;200;0
WireConnection;192;8;203;0
WireConnection;103;0;16;0
WireConnection;25;0;19;0
WireConnection;207;0;89;0
WireConnection;207;1;206;0
WireConnection;92;0;207;0
WireConnection;204;0;166;0
WireConnection;204;1;205;0
WireConnection;168;0;204;0
ASEEND*/
//CHKSM=1D36F598FF619864B5A68EBF650FE4990112E2D5