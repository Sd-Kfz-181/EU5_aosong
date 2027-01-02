Includes = {
	"cw/camera.fxh"
    "cw/shadow.fxh"
	"jomini/jomini_fog.fxh"
	"fog_of_war.fxh"
	"jomini/jomini_flat_border.fxh"
	"standardfuncsgfx.fxh"
	"flatmap_lerp.fxh"
    "jomini/jomini_lighting.fxh"
	"terra_incognita_visibility.fxh"
}

VertexStruct VS_OUTPUT_PDX_BORDER
{
	float4 Position : PDX_POSITION;
	float3 WorldSpacePos : TEXCOORD0;
	float2 UV : TEXCOORD1;
	float AlphaMultipliyer : PSIZE0;
	float SmoothTexture : PSIZE1;
	float BorderLod : PSIZE2;
    float3 Normal : TEXCOORD2;
};

Code =
[[
	float4 UnpackJominiColor( uint Packed )
	{
		return float4( uint4( ( Packed >> 16 ) & 0xff, ( Packed >> 8 ) & 0xff, Packed & 0xff, Packed >> 24) ) / UINT8_MAX;
	}
]]

VertexShader =
{
	Code = [[

bool HZFutureBank(float2 p) {
 if (p.x < 12596.0f || p.x > 15004.0f || p.y < 746.0f || p.y > 3004.0f) return false;
 if ((p.x>=12971.0f && p.y>=1413.0f && p.x<13193.0f && p.y<2177.0f)) { if ((p.x>=12971.0f && p.y>=1413.0f && p.x<13029.0f && p.y<1451.0f)) { if (GetHeight(float2(12999.5f,1432.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=12971.0f && p.y>=1977.0f && p.x<13037.0f && p.y<2010.0f)) { if (GetHeight(float2(13006.5f,1993.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13017.0f && p.y>=1510.0f && p.x<13048.0f && p.y<1546.0f)) { if (GetHeight(float2(13032.5f,1526.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13094.0f && p.y>=1876.0f && p.x<13123.0f && p.y<1911.0f)) { if (GetHeight(float2(13110.5f,1899.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13109.0f && p.y>=2106.0f && p.x<13193.0f && p.y<2177.0f)) { if (GetHeight(float2(13118.5f,2169.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=12979.0f && p.y>=1901.0f && p.x<13062.0f && p.y<1916.0f)) { if (GetHeight(float2(13019.5f,1911.5f))<GetWaterHeight()-0.01f) return true; } }
if ((p.x>=12907.0f && p.y>=1788.0f && p.x<12959.0f && p.y<1813.0f)) { if ((p.x>=12907.0f && p.y>=1788.0f && p.x<12959.0f && p.y<1813.0f)) { if (GetHeight(float2(12931.5f,1803.5f))<GetWaterHeight()-0.01f) return true; } }
if ((p.x>=13532.0f && p.y>=2016.0f && p.x<13709.0f && p.y<2575.0f)) { if ((p.x>=13532.0f && p.y>=2016.0f && p.x<13589.0f && p.y<2071.0f)) { if (GetHeight(float2(13570.5f,2048.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13645.0f && p.y>=2511.0f && p.x<13709.0f && p.y<2575.0f)) { if (GetHeight(float2(13677.5f,2533.5f))<GetWaterHeight()-0.01f) return true; } }
if ((p.x>=13697.0f && p.y>=1513.0f && p.x<13932.0f && p.y<2648.0f)) { if ((p.x>=13697.0f && p.y>=2546.0f && p.x<13777.0f && p.y<2648.0f)) { if (GetHeight(float2(13739.5f,2588.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13733.0f && p.y>=2493.0f && p.x<13809.0f && p.y<2533.0f)) { if (GetHeight(float2(13770.5f,2514.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13831.0f && p.y>=2380.0f && p.x<13873.0f && p.y<2422.0f)) { if (GetHeight(float2(13851.5f,2400.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13820.0f && p.y>=1513.0f && p.x<13932.0f && p.y<1634.0f)) { if (GetHeight(float2(13851.5f,1559.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13746.0f && p.y>=1816.0f && p.x<13831.0f && p.y<1927.0f)) { if (GetHeight(float2(13789.5f,1870.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13848.0f && p.y>=1916.0f && p.x<13885.0f && p.y<1960.0f)) { if (GetHeight(float2(13867.5f,1940.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13797.0f && p.y>=1996.0f && p.x<13845.0f && p.y<2029.0f)) { if (GetHeight(float2(13817.5f,2012.5f))<GetWaterHeight()-0.01f) return true; } }
if ((p.x>=14040.0f && p.y>=1341.0f && p.x<14280.0f && p.y<2448.0f)) { if ((p.x>=14195.0f && p.y>=2407.0f && p.x<14243.0f && p.y<2448.0f)) { if (GetHeight(float2(14215.5f,2426.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=14168.0f && p.y>=2329.0f && p.x<14207.0f && p.y<2366.0f)) { if (GetHeight(float2(14186.5f,2349.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=14040.0f && p.y>=1551.0f && p.x<14143.0f && p.y<1654.0f)) { if (GetHeight(float2(14105.5f,1607.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=14043.0f && p.y>=1619.0f && p.x<14079.0f && p.y<1656.0f)) { if (GetHeight(float2(14058.5f,1643.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=14209.0f && p.y>=1341.0f && p.x<14280.0f && p.y<1408.0f)) { if (GetHeight(float2(14248.5f,1378.5f))<GetWaterHeight()-0.01f) return true; } }
if ((p.x>=13867.0f && p.y>=1508.0f && p.x<14007.0f && p.y<1980.0f)) { if ((p.x>=13889.0f && p.y>=1715.0f && p.x<14006.0f && p.y<1835.0f)) { if (GetHeight(float2(13946.5f,1800.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13867.0f && p.y>=1508.0f && p.x<13926.0f && p.y<1558.0f)) { if (GetHeight(float2(13904.5f,1535.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13926.0f && p.y>=1683.0f && p.x<13987.0f && p.y<1741.0f)) { if (GetHeight(float2(13941.5f,1716.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13930.0f && p.y>=1541.0f && p.x<14007.0f && p.y<1675.0f)) { if (GetHeight(float2(13987.5f,1607.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13907.0f && p.y>=1921.0f && p.x<13951.0f && p.y<1980.0f)) { if (GetHeight(float2(13929.5f,1951.5f))<GetWaterHeight()-0.01f) return true; } }
if ((p.x>=14220.0f && p.y>=1558.0f && p.x<14392.0f && p.y<2309.0f)) { if ((p.x>=14220.0f && p.y>=1558.0f && p.x<14325.0f && p.y<1641.0f)) { if (GetHeight(float2(14269.5f,1600.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=14241.0f && p.y>=2091.0f && p.x<14274.0f && p.y<2180.0f)) { if (GetHeight(float2(14258.5f,2139.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=14276.0f && p.y>=2249.0f && p.x<14316.0f && p.y<2309.0f)) { if (GetHeight(float2(14297.5f,2284.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=14362.0f && p.y>=1962.0f && p.x<14392.0f && p.y<2013.0f)) { if (GetHeight(float2(14376.5f,1989.5f))<GetWaterHeight()-0.01f) return true; } }
if ((p.x>=14436.0f && p.y>=1238.0f && p.x<14598.0f && p.y<1844.0f)) { if ((p.x>=14509.0f && p.y>=1614.0f && p.x<14547.0f && p.y<1670.0f)) { if (GetHeight(float2(14529.5f,1641.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=14501.0f && p.y>=1803.0f && p.x<14548.0f && p.y<1844.0f)) { if (GetHeight(float2(14526.5f,1821.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=14449.0f && p.y>=1375.0f && p.x<14479.0f && p.y<1408.0f)) { if (GetHeight(float2(14460.5f,1389.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=14447.0f && p.y>=1480.0f && p.x<14476.0f && p.y<1510.0f)) { if (GetHeight(float2(14461.5f,1495.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=14436.0f && p.y>=1238.0f && p.x<14470.0f && p.y<1260.0f)) { if (GetHeight(float2(14453.5f,1249.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=14572.0f && p.y>=1746.0f && p.x<14598.0f && p.y<1772.0f)) { if (GetHeight(float2(14586.5f,1757.5f))<GetWaterHeight()-0.01f) return true; } }
 return false;
}
]]
 MainCode VertexShader
	{
		Input = "VS_INPUT_PDX_BORDER"
		Output = "VS_OUTPUT_PDX_BORDER"
		Code
		[[			
			PDX_MAIN
			{
				VS_OUTPUT_PDX_BORDER Out;
				float DisappearLevel = 700.0f;
				#ifdef DISAPPEAR_LEVEL
					DisappearLevel = DISAPPEAR_LEVEL;
				#endif
				
				
				float TooSmall = saturate ( 0.001f * ( DisappearLevel - CameraPosition.y ) );
				#ifdef FARAWAY_DISTANCE
					float TooSmallForSize = saturate ( 0.001f * ( FARAWAY_DISTANCE - CameraPosition.y ) );
				#else
					float TooSmallForSize = saturate ( 0.001f * ( 1500 - CameraPosition.y ) );
				#endif
				//We always shrink the borders (as they have multipliyed by this amount the desired width in code) to be able to unshirnk them when zooming out if they are being drawn and avoid artifacts
				#ifdef FARAWAY_WIDTH_MULT
					float SizeMult = 1+FARAWAY_WIDTH_MULT*(1-TooSmallForSize);
				#else
					float SizeMult =1+(1-TooSmallForSize);
				#endif
				
				//using the max height instead of the correct height will make borders smoother and go over the terrain in most of the cases
				SUnpackedBorderInput ProcessedInput = UnpackPdxBorder(Input);
				float InputPositionHeight = GetHeight( ProcessedInput.Position );
				float CenterPositionHeight = GetHeight( ProcessedInput.Center );
				// MaxHeight = max(InputPositionHeight, GetHeight( ProcessedInput.Center ));
				float3 VertexPos3d = float3( ProcessedInput.Position .x, InputPositionHeight, ProcessedInput.Position .y );                
				float3 CenterPos3d = float3( ProcessedInput.Center.x, CenterPositionHeight, ProcessedInput.Center.y );
				float OriginalHalfWidth = length( ProcessedInput.Position - ProcessedInput.Center );
				
				#ifdef WIDTH
					SizeMult *= WIDTH;
				#endif
				
				VertexPos3d = CenterPos3d + normalize( VertexPos3d - CenterPos3d ) * OriginalHalfWidth * SizeMult;
				
				const float SampleWidth = 0.1f;
				float HeightSampleX = GetHeight( float2( VertexPos3d.x + SampleWidth, VertexPos3d.z ));
				float HeightSampleY = GetHeight( float2( VertexPos3d.x, VertexPos3d.z + SampleWidth ));
				float3 X = float3( SampleWidth,HeightSampleX - VertexPos3d.y, 0.0f );
				float3 Z = float3( 0.0f, HeightSampleY - VertexPos3d.y, SampleWidth );
				Out.Normal = normalize( -cross( X, Z ) );
				
                AdjustFlatMapHeight( VertexPos3d );
				VertexPos3d.y += _HeightOffset;
				#ifdef SEA_LEVEL
					VertexPos3d.y = max(VertexPos3d.y, GetWaterHeight());
				#endif

				float MaxHeight = max(max(max(InputPositionHeight,CenterPositionHeight),HeightSampleX),HeightSampleY);
				float MinHeight = min(min(min(InputPositionHeight,CenterPositionHeight),HeightSampleX),HeightSampleY);
				float HeightDifference = MaxHeight - MinHeight;
				HeightDifference*=0.6f;//This value is added by trial and error (1.0f) would avoid all clipping but trees start to bein drawn below in mountains
				HeightDifference = max(HeightDifference,0.01f); //Minimum offset for avoiding z-fighting in a totally flat terrain
				Out.Position = FixProjectionAndMul( ViewProjectionMatrix, float4( VertexPos3d, 1.0 ) );
				float4 BiasPosition = FixProjectionAndMul( ViewProjectionMatrix, float4( VertexPos3d.x,VertexPos3d.y+HeightDifference,VertexPos3d.z, 1.0 ) );
				Out.Position.z = BiasPosition.z;
				Out.WorldSpacePos = VertexPos3d;
                Out.UV = ProcessedInput.UV;
				
				Out.AlphaMultipliyer =TooSmall;
#ifdef HZ_LOCAL_BANK
    float2 hzCenter = ProcessedInput.Center;
    if (HZFutureBank(hzCenter)) {
        float2 side = (ProcessedInput.Position-hzCenter) / max(OriginalHalfWidth,0.001f);
        float floorY = min(CenterPositionHeight,min(GetHeight(hzCenter+side*1.25f),GetHeight(hzCenter-side*1.25f)));
        Out.AlphaMultipliyer *= smoothstep(-0.12f,0.03f,floorY-GetWaterHeight());
    }
#endif
				Out.SmoothTexture = TooSmallForSize;
				Out.BorderLod = log2(max (1,CameraPosition.y/32.0f));
				return Out;
			}
		]]
	}
}


PixelShader =
{	
	TextureSampler BorderTexture
	{
		Index = 0
		MagFilter = "Linear"
		MinFilter = "Linear"
		MipFilter = "Linear"
		SampleModeU = "Wrap"
		SampleModeV = "Wrap"
	}

	TextureSampler ProvinceColorIndirectionTexture
	{
		Ref = JominiProvinceColorIndirection
		MagFilter = "Point"
		MinFilter = "Point"
		MipFilter = "Point"
		SampleModeU = "Wrap"
		SampleModeV = "Border"
		Border_Color = { 0 0 0 0 }
	}
	
	TextureSampler ShadowTexture
	{
		Ref = PdxShadowmap
		MagFilter = "Linear"
		MinFilter = "Linear"
		MipFilter = "Linear"
		SampleModeU = "Clamp"
		SampleModeV = "Clamp"
		CompareFunction = less_equal
		SamplerType = "Compare"
	}
	TextureSampler EnvironmentMap
	{
		Ref = JominiEnvironmentMap
		MagFilter = "Linear"
		MinFilter = "Linear"
		MipFilter = "Linear"
		SampleModeU = "Clamp"
		SampleModeV = "Clamp"
		Type = "Cube"
	}

	MainCode PixelShader
	{
		Input = "VS_OUTPUT_PDX_BORDER"
		Output = "PDX_COLOR"
		Code
		[[	
			PDX_MAIN
			{
				#ifdef PDX_USE_MIPLEVELTOOL
					float4 Diffuse = PdxTex2DLodMipTool( BorderTexture, Input.UV, Input.BorderLod);
				#else
					float4 Diffuse = PdxTex2DLod( BorderTexture, Input.UV, Input.BorderLod);
				#endif // PDX_USE_MIPLEVELTOOL

				#ifdef USER_COLOR
					float4 UserColor = UnpackJominiColor( _UserId );
					float3 GreyscaleUserColor = dot(UserColor.xyz, float3(0.299, 0.587, 0.114)).xxx; // matches human color perception
					UserColor.rgb = lerp(UserColor.rgb, GreyscaleUserColor, 0.2f);
					UserColor.rgb *= 0.9f;
					Diffuse.rgb *= UserColor.rgb;
					#ifdef NOT_USER_COLOR_IN_FLATMAP
					float FlatMapBlend = GetNoisyFlatMapLerp( Input.WorldSpacePos, GetFlatMapLerp() ).x;
					Diffuse.rgb *= 1.0f - FlatMapBlend;
					Diffuse.a = lerp( Diffuse.a, 0.5f, FlatMapBlend );
					#endif
					
				#endif

				#ifdef PULSATE
					Diffuse.rgb *= 1.0f + pow( sin( GetGlobalTime() * 2 ) * 0.5f + 0.5f, 1.5 ) * 3.0f;
				#endif
				#ifdef PULSATE_ROTATE
					Diffuse.rgb *= 1.0f + pow( sin( GetGlobalTime() * 2 + 0.2f * (Input.WorldSpacePos.x + Input.WorldSpacePos.z) ) * 0.5f + 0.5f, 1.5 ) * 3.0f;
				#endif
				
				if( GetFlatMapLerp() < 1.0f ) 
				{
					// diffuse lighting (no specular)
					float ShadowBias = RemapClamped( length( Input.WorldSpacePos - CameraPosition ), 60.0f, 130.0f, 0.0f, 5.0f );
					float4 ShadowProj = mul( ShadowMapTextureMatrix, float4( Input.WorldSpacePos + ToSunDir * ShadowBias, 1.0 ) );
					float ShadowTerm = CalculateShadow( ShadowProj, ShadowTexture );

					// Sample environment map for IBL ambient light
					float3 RotatedDiffuseCubemapUV = mul( CastTo3x3( CubemapYRotation ), Input.Normal );
					float3 IBLDiffuseLight = PdxTexCubeLod( EnvironmentMap, RotatedDiffuseCubemapUV, ( PDX_NumMips - 1 - PDX_MipOffset ) ).rgb * CubemapIntensity;

					// Calc light from the sun
					float NdotL = saturate( dot( Input.Normal, ToSunDir ) ) + 1e-5;
					float3 SunDiffuseLight = SunDiffuse * SunIntensity * ShadowTerm * NdotL / PI;

					Diffuse.rgb = Diffuse.rgb * ( SunDiffuseLight + IBLDiffuseLight );

					float3 Unfogged = Diffuse.rgb;
					Diffuse.rgb = ApplyFogOfWar( Diffuse.rgb, Input.WorldSpacePos, FogOfWarAlpha );
					Diffuse.rgb = ApplyDistanceFog( Diffuse.rgb, Input.WorldSpacePos );
					Diffuse.rgb = lerp( Diffuse.rgb, Unfogged, GetFlatMapLerp() );
				}
				

				Diffuse.a*=(saturate(Input.UV.y)==Input.UV.y);
				#ifndef ALWAYS_DRAW
					Diffuse.a *= _Alpha*Input.AlphaMultipliyer;
				#else
					Diffuse.a *= _Alpha;
					#ifdef  MAX_ALPHA
						Diffuse.a=lerp(MAX_ALPHA,Diffuse.a,Input.SmoothTexture);	
					#else
						Diffuse.a=lerp(1.0f,Diffuse.a,Input.SmoothTexture);
					#endif
				#endif
				#ifndef SEA_LEVEL
					Diffuse.a *=smoothstep(-1,0,Input.WorldSpacePos.y-GetWaterHeight());
				#endif
				
				#ifndef IGNORE_TERRA_INCOGNITA
					if(GetBorderTakeTerraIncognitaIntoAccount() > 0)
					{
					float Dummy = 0;
					#ifdef LOW_QUALITY_SHADERS
						Diffuse.a = Diffuse.a * GetVisibility(Input.WorldSpacePos.xz, Dummy);
					#else
						Diffuse.a = Diffuse.a * GetBilinear(Input.WorldSpacePos.xz, Dummy);
						Diffuse.rgb *= Diffuse.a;
					#endif
					}
				#endif

				return Diffuse;
			}
		]]
	}
}

BlendState BlendState
{
	BlendEnable = yes
	SourceBlend = "SRC_ALPHA"
	DestBlend = "INV_SRC_ALPHA"
	WriteMask = "RED|GREEN|BLUE"
}

RasterizerState RasterizerState
{
	#CullMode = None
    #fillmode = wireframe
    DepthBias = -80000
	SlopeScaleDepthBias = -2
}

DepthStencilState DepthStencilState
{
	DepthEnable = yes
	DepthWriteEnable = no
	StencilEnable = yes
	FrontStencilFunc = not_equal
	StencilRef = 1
}

Effect PdxBorder
{

	VertexShader = "VertexShader"
	PixelShader = "PixelShader"
	Defines = { "HZ_LOCAL_BANK" "ENABLE_TERRAIN" "ENABLE_GAME_CONSTANTS" }
}

#Disappear levels reflect the values in ZOOM_STEPS game/loading_screen/gfx/defines/00_gfx.txt

Effect PdxBorderL10
{
	VertexShader = "VertexShader"
	PixelShader = "PixelShader"
	Defines = { "HZ_LOCAL_BANK"  "ENABLE_TERRAIN" "ENABLE_GAME_CONSTANTS"
	 "DISAPPEAR_LEVEL 1000.0"
	}
}

Effect CountryBorder
{
	VertexShader = "VertexShader"
	PixelShader = "PixelShader"
	Defines = { "USER_COLOR" "ENABLE_TERRAIN" "ENABLE_GAME_CONSTANTS" "NOT_USER_COLOR_IN_FLATMAP" 
	 "DISAPPEAR_LEVEL 3583.0"
	 "FARAWAY_WIDTH_MULT 2.0"
	 "FARAWAY_DISTANCE 1500.0"
	}
}

Effect MarketBorder
{
	VertexShader = "VertexShader"
	PixelShader = "PixelShader"
	Defines = { "USER_COLOR" "ALWAYS_DRAW" "ENABLE_TERRAIN" "ENABLE_GAME_CONSTANTS"
	 "MAX_ALPHA 0.25"
	 "WIDTH 0.75f"
	 "FARAWAY_WIDTH_MULT 3.0"
	  }
}

Effect ImpassableBorder
{
	VertexShader = "VertexShader"
	PixelShader = "PixelShader"
	Defines = { "IMPASSABLE_BORDER" "ENABLE_TERRAIN" "ENABLE_GAME_CONSTANTS" }
}

Effect PdxBorderSelected
{
	VertexShader = "VertexShader"
	PixelShader = "PixelShader"
	Defines = {  "SEA_LEVEL" "ALWAYS_DRAW" "ENABLE_TERRAIN" "ENABLE_GAME_CONSTANTS"
	 "FARAWAY_WIDTH_MULT 3.0"
	  }
}

Effect PdxBorderLobbySelected
{
	VertexShader = "VertexShader"
	PixelShader = "PixelShader"
	Defines = {  "SEA_LEVEL" "ALWAYS_DRAW" "ENABLE_TERRAIN" "ENABLE_GAME_CONSTANTS" 
	 "FARAWAY_WIDTH_MULT 3.0"
	}
}


Effect PdxBorderSea
{
	VertexShader = "VertexShader"
	PixelShader = "PixelShader"
	Defines = { "SEA_LEVEL" "ENABLE_TERRAIN" "ENABLE_GAME_CONSTANTS"
	 "DISAPPEAR_LEVEL 3583.0"
	}
}
Effect PdxBorderBlockaded
{
	VertexShader = "VertexShader"
	PixelShader = "PixelShader"
	Defines = { "SEA_LEVEL" "ENABLE_TERRAIN" "ENABLE_GAME_CONSTANTS"
	 "DISAPPEAR_LEVEL 3583.0"
	 "WIDTH 4.0"
	}
}
Effect PdxBorderSeaImpassable
{
	VertexShader = "VertexShader"
	PixelShader = "PixelShader"
	Defines = { "SEA_LEVEL" "ALWAYS_DRAW"  "ENABLE_TERRAIN" "ENABLE_GAME_CONSTANTS"
	"MAX_ALPHA 0.25"
	"FARAWAY_WIDTH_MULT 3.0"
	  }
}

Effect WarBorder
{
	VertexShader = "VertexShader"
	PixelShader = "PixelShader"
	Defines = { "PULSATE" "ALWAYS_DRAW" "ENABLE_TERRAIN" "ENABLE_GAME_CONSTANTS"
	 "FARAWAY_WIDTH_MULT 3.0"
	 }
}


Effect AlliesBorder
{
	VertexShader = "VertexShader"
	PixelShader = "PixelShader"
	Defines = { "PULSATE" "ALWAYS_DRAW" "ENABLE_TERRAIN" "ENABLE_GAME_CONSTANTS"
	 "FARAWAY_WIDTH_MULT 3.0"
	 }
}

Effect ExplorationBorder
{
	VertexShader = "VertexShader"
	PixelShader = "PixelShader"
	Defines = {  "SEA_LEVEL" "ALWAYS_DRAW" "ENABLE_TERRAIN" "ENABLE_GAME_CONSTANTS" "IGNORE_TERRA_INCOGNITA"
	 "FARAWAY_WIDTH_MULT 3.0"
	 }
}
