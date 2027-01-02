Includes = {
	"flatmap_lerp.fxh"
	"pdxmesh_base.fxh"
	"cw/terrain.fxh"
	"terrain.fxh"
	"winter.fxh"
	"dynamic_masks.fxh"
	"jomini/jomini_mapobject.fxh"
	"pdxterrain2.fxh"
}

BlendState GBufferBlendState
{
	BlendEnable = yes
	SourceBlend = "ONE"
	DestBlend = "ZERO"
	BlendOp = "ADD"
	SourceAlpha = "ONE"
	DestAlpha = "ZERO"
	BlendOpAlpha = "ADD"
	WriteMask = "RED|GREEN|BLUE|ALPHA"
}

VertexStruct VS_OUTPUT_CHAMELEON
{
	float4 Position			: PDX_POSITION;
	float3 WorldSpacePos	: TEXCOORD1;
	float4 ShadowProj		: TEXCOORD2;
	float3 Normal			: TEXCOORD3;
};

DepthStencilState ChameleonStencilState
{
	DepthEnable = yes
	DepthWriteEnable = no
}

VertexShader =
{
 Code = [[

#if defined(ENABLE_TERRAIN)
bool HZNearSettlement(float2 p) {
 if (p.x < 12594.0f || p.x > 15006.0f || p.y < 744.0f || p.y > 3006.0f) return false;
 if ((p.x>=12994.0f && p.y>=1427.0f && p.x<13124.0f && p.y<2175.0f)) { if ((p.x>=12994.0f && p.y>=1427.0f && p.x<13005.0f && p.y<1438.0f)) { if (GetHeight(float2(12999.5f,1432.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13001.0f && p.y>=1988.0f && p.x<13012.0f && p.y<1999.0f)) { if (GetHeight(float2(13006.5f,1993.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13027.0f && p.y>=1521.0f && p.x<13038.0f && p.y<1532.0f)) { if (GetHeight(float2(13032.5f,1526.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13105.0f && p.y>=1894.0f && p.x<13116.0f && p.y<1905.0f)) { if (GetHeight(float2(13110.5f,1899.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13113.0f && p.y>=2164.0f && p.x<13124.0f && p.y<2175.0f)) { if (GetHeight(float2(13118.5f,2169.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13014.0f && p.y>=1906.0f && p.x<13025.0f && p.y<1917.0f)) { if (GetHeight(float2(13019.5f,1911.5f))<GetWaterHeight()-0.01f) return true; } }
if ((p.x>=12926.0f && p.y>=1798.0f && p.x<12937.0f && p.y<1809.0f)) { if ((p.x>=12926.0f && p.y>=1798.0f && p.x<12937.0f && p.y<1809.0f)) { if (GetHeight(float2(12931.5f,1803.5f))<GetWaterHeight()-0.01f) return true; } }
if ((p.x>=13565.0f && p.y>=2043.0f && p.x<13683.0f && p.y<2539.0f)) { if ((p.x>=13565.0f && p.y>=2043.0f && p.x<13576.0f && p.y<2054.0f)) { if (GetHeight(float2(13570.5f,2048.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13672.0f && p.y>=2528.0f && p.x<13683.0f && p.y<2539.0f)) { if (GetHeight(float2(13677.5f,2533.5f))<GetWaterHeight()-0.01f) return true; } }
if ((p.x>=13734.0f && p.y>=1554.0f && p.x<13857.0f && p.y<2594.0f)) { if ((p.x>=13734.0f && p.y>=2583.0f && p.x<13745.0f && p.y<2594.0f)) { if (GetHeight(float2(13739.5f,2588.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13765.0f && p.y>=2509.0f && p.x<13776.0f && p.y<2520.0f)) { if (GetHeight(float2(13770.5f,2514.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13846.0f && p.y>=2395.0f && p.x<13857.0f && p.y<2406.0f)) { if (GetHeight(float2(13851.5f,2400.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13846.0f && p.y>=1554.0f && p.x<13857.0f && p.y<1565.0f)) { if (GetHeight(float2(13851.5f,1559.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13784.0f && p.y>=1865.0f && p.x<13795.0f && p.y<1876.0f)) { if (GetHeight(float2(13789.5f,1870.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13812.0f && p.y>=2007.0f && p.x<13823.0f && p.y<2018.0f)) { if (GetHeight(float2(13817.5f,2012.5f))<GetWaterHeight()-0.01f) return true; } }
if ((p.x>=14053.0f && p.y>=1602.0f && p.x<14221.0f && p.y<2432.0f)) { if ((p.x>=14210.0f && p.y>=2421.0f && p.x<14221.0f && p.y<2432.0f)) { if (GetHeight(float2(14215.5f,2426.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=14181.0f && p.y>=2344.0f && p.x<14192.0f && p.y<2355.0f)) { if (GetHeight(float2(14186.5f,2349.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=14100.0f && p.y>=1602.0f && p.x<14111.0f && p.y<1613.0f)) { if (GetHeight(float2(14105.5f,1607.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=14053.0f && p.y>=1638.0f && p.x<14064.0f && p.y<1649.0f)) { if (GetHeight(float2(14058.5f,1643.5f))<GetWaterHeight()-0.01f) return true; } }
if ((p.x>=13862.0f && p.y>=1530.0f && p.x<13993.0f && p.y<1957.0f)) { if ((p.x>=13941.0f && p.y>=1795.0f && p.x<13952.0f && p.y<1806.0f)) { if (GetHeight(float2(13946.5f,1800.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13899.0f && p.y>=1530.0f && p.x<13910.0f && p.y<1541.0f)) { if (GetHeight(float2(13904.5f,1535.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13936.0f && p.y>=1711.0f && p.x<13947.0f && p.y<1722.0f)) { if (GetHeight(float2(13941.5f,1716.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13982.0f && p.y>=1602.0f && p.x<13993.0f && p.y<1613.0f)) { if (GetHeight(float2(13987.5f,1607.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13924.0f && p.y>=1946.0f && p.x<13935.0f && p.y<1957.0f)) { if (GetHeight(float2(13929.5f,1951.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=13862.0f && p.y>=1935.0f && p.x<13873.0f && p.y<1946.0f)) { if (GetHeight(float2(13867.5f,1940.5f))<GetWaterHeight()-0.01f) return true; } }
if ((p.x>=14243.0f && p.y>=1373.0f && p.x<14382.0f && p.y<2290.0f)) { if ((p.x>=14243.0f && p.y>=1373.0f && p.x<14254.0f && p.y<1384.0f)) { if (GetHeight(float2(14248.5f,1378.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=14264.0f && p.y>=1595.0f && p.x<14275.0f && p.y<1606.0f)) { if (GetHeight(float2(14269.5f,1600.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=14253.0f && p.y>=2134.0f && p.x<14264.0f && p.y<2145.0f)) { if (GetHeight(float2(14258.5f,2139.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=14292.0f && p.y>=2279.0f && p.x<14303.0f && p.y<2290.0f)) { if (GetHeight(float2(14297.5f,2284.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=14371.0f && p.y>=1984.0f && p.x<14382.0f && p.y<1995.0f)) { if (GetHeight(float2(14376.5f,1989.5f))<GetWaterHeight()-0.01f) return true; } }
if ((p.x>=14448.0f && p.y>=1244.0f && p.x<14535.0f && p.y<1827.0f)) { if ((p.x>=14524.0f && p.y>=1636.0f && p.x<14535.0f && p.y<1647.0f)) { if (GetHeight(float2(14529.5f,1641.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=14521.0f && p.y>=1816.0f && p.x<14532.0f && p.y<1827.0f)) { if (GetHeight(float2(14526.5f,1821.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=14455.0f && p.y>=1384.0f && p.x<14466.0f && p.y<1395.0f)) { if (GetHeight(float2(14460.5f,1389.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=14456.0f && p.y>=1490.0f && p.x<14467.0f && p.y<1501.0f)) { if (GetHeight(float2(14461.5f,1495.5f))<GetWaterHeight()-0.01f) return true; }
if ((p.x>=14448.0f && p.y>=1244.0f && p.x<14459.0f && p.y<1255.0f)) { if (GetHeight(float2(14453.5f,1249.5f))<GetWaterHeight()-0.01f) return true; } }
if ((p.x>=14581.0f && p.y>=1752.0f && p.x<14592.0f && p.y<1763.0f)) { if ((p.x>=14581.0f && p.y>=1752.0f && p.x<14592.0f && p.y<1763.0f)) { if (GetHeight(float2(14586.5f,1757.5f))<GetWaterHeight()-0.01f) return true; } }
 return false;
}
#endif
]]
MainCode VS_hz_settled_map
	{
		Input = "VS_INPUT_PDXMESH_MAPOBJECT"
		Output = "VS_OUTPUT"
		Code
		[[
			PDX_MAIN
			{
				float4x4 WorldMatrix = UnpackAndGetMapObjectWorldMatrix( Input.Index24_Packed1_Opacity6_Sign1 );
				WorldMatrix[1][3]=GetHeight(float2 (WorldMatrix[0][3],WorldMatrix[2][3]));
				VS_OUTPUT Out = ConvertOutput( StandardVertexShader( PdxMeshConvertInput( Input ), 0/*bone offset not supported*/, WorldMatrix ) );
				Out.InstanceIndex = Input.Index24_Packed1_Opacity6_Sign1;
				float2 hzCenter=float2(WorldMatrix[0][3],WorldMatrix[2][3]);
    if (HZNearSettlement(hzCenter) && GetHeight(hzCenter)<GetWaterHeight()-0.01f)
        Out.Position = float4(0.0f,0.0f,2.0f,1.0f);
    return Out;
			}
		]]
	}
MainCode VS_hz_settled_map_shadow
	{
		Input = "VS_INPUT_PDXMESH_MAPOBJECT"
		Output = "VS_OUTPUT_MAPOBJECT_SHADOW"
		Code
		[[
			PDX_MAIN
			{
				float4x4 WorldMatrix = UnpackAndGetMapObjectWorldMatrix( Input.Index24_Packed1_Opacity6_Sign1 );
				WorldMatrix[1][3]=GetHeight(float2 (WorldMatrix[0][3],WorldMatrix[2][3]));
				VS_OUTPUT_PDXMESHSHADOW Shadow = StandardVertexShaderShadow( PdxMeshConvertInput( Input ), 0/*bone offset not supported*/, WorldMatrix ) ;
				VS_OUTPUT_MAPOBJECT_SHADOW Out ;
				Out.Position = Shadow.Position;
				Out.UV = Shadow.UV;
				Out.Index24_Packed1_Opacity6_Sign1 = Input.Index24_Packed1_Opacity6_Sign1;
				float2 hzCenter=float2(WorldMatrix[0][3],WorldMatrix[2][3]);
    if (HZNearSettlement(hzCenter) && GetHeight(hzCenter)<GetWaterHeight()-0.01f)
        Out.Position = float4(0.0f,0.0f,2.0f,1.0f);
    return Out;
			}
		]]
	}

MainCode VS_hz_city
	{
		Input = "VS_INPUT_PDXMESHSTANDARD"
		Output = "VS_OUTPUT"
		Code
		[[
			PDX_MAIN
			{
				VS_OUTPUT Out;
				#if defined(CONSTRUCTION_PREVENTION_MIN)||defined(CONSTRUCTION_PREVENTION_MAX)
					//Type SCityGfxConstants
					float4 UserDataRaw0 = Data[Input.InstanceIndices.y + PDXMESH_USER_DATA_OFFSET + 0];
					float Slot =  floor(UserDataRaw0.w);
					float BuildingPercentage = GetBuildingPercentageConstructed(UserDataRaw0.z,Slot);
					#ifdef CONSTRUCTION_PREVENTION_MULT
						BuildingPercentage*=CONSTRUCTION_PREVENTION_MULT; 
					#endif
					Out.Position = vec4(0.0);
					Out.Normal= vec3(0.0);
					Out.Tangent= vec3(0.0);
					Out.Bitangent= vec3(0.0);
					Out.UV0	= vec2(0.0);
					Out.UV1	= vec2(0.0);
					Out.WorldSpacePos = vec3(0.0);
					Out.InstanceIndex = Input.InstanceIndices.y;
					float PositionPercentage = UserDataRaw0.w-Slot;
				#endif
				#if defined(CONSTRUCTION_PREVENTION_MAX)
					if( PositionPercentage >= BuildingPercentage + CONSTRUCTION_PREVENTION_MAX)
					{
						return Out;
					}
				#endif
				#if defined(CONSTRUCTION_PREVENTION_MIN)
					if( PositionPercentage < BuildingPercentage - CONSTRUCTION_PREVENTION_MIN)
					{
						return Out;
					}
				#endif
				Out = ConvertOutput( StandardVertexShader( Input ) );
				Out.InstanceIndex = Input.InstanceIndices.y;
				#ifdef ROTATE_UV
					Out.UV0 = RotateUV( Out.UV0, GetScaledGlobalTime() * ROTATE_UV_SPEED );
				#endif
				#ifdef UV_PULSE
					Out.UV0 = PulseScaleUV( Out.UV0, GetScaledGlobalTime() );
				#endif
				
#if defined(ENABLE_TERRAIN)
    float4x4 hzWorld = PdxMeshGetWorldMatrix(Input.InstanceIndices.y);
    float2 hzPivot = float2(hzWorld[0][3],hzWorld[2][3]);
    if (HZNearSettlement(hzPivot)) {
        if (GetHeight(hzPivot)<GetWaterHeight()-0.01f) Out.Position=float4(0.0f,0.0f,2.0f,1.0f);
    }
#endif
    return Out;
			}
		]]
	}
MainCode VS_hz_city_shadow
	{
		Input = "VS_INPUT_PDXMESHSTANDARD"
		Output = "VS_OUTPUT_PDXMESHSHADOWSTANDARD"
		Code
		[[
			PDX_MAIN
			{
				VS_OUTPUT_PDXMESHSHADOWSTANDARD Out;
				#if defined(CONSTRUCTION_PREVENTION_MIN)||defined(CONSTRUCTION_PREVENTION_MAX)
					//Type SCityGfxConstants
					float4 UserDataRaw0 = Data[Input.InstanceIndices.y + PDXMESH_USER_DATA_OFFSET + 0];
					float Slot =  floor(UserDataRaw0.w);
					float BuildingPercentage = GetBuildingPercentageConstructed(UserDataRaw0.z,Slot);
					#ifdef CONSTRUCTION_PREVENTION_MULT
						BuildingPercentage*=CONSTRUCTION_PREVENTION_MULT; 
					#endif
					Out.Position = vec4(0.0);
					Out.UV_InstanceIndex= vec3(0.0);
					float PositionPercentage = UserDataRaw0.w-Slot;
				#endif
				#if defined(CONSTRUCTION_PREVENTION_MAX)
					if( PositionPercentage >= BuildingPercentage + CONSTRUCTION_PREVENTION_MAX)
					{
						return Out;
					}
				#endif
				#if defined(CONSTRUCTION_PREVENTION_MIN)
					if( PositionPercentage < BuildingPercentage - CONSTRUCTION_PREVENTION_MIN)
					{
						return Out;
					}
				#endif
				Out = StandardVertexShaderShadow( Input );
				
#if defined(ENABLE_TERRAIN)
    float4x4 hzWorld = PdxMeshGetWorldMatrix(Input.InstanceIndices.y);
    float2 hzPivot = float2(hzWorld[0][3],hzWorld[2][3]);
    if (HZNearSettlement(hzPivot)) {
        if (GetHeight(hzPivot)<GetWaterHeight()-0.01f) Out.Position=float4(0.0f,0.0f,2.0f,1.0f);
    }
#endif
    return Out;
			}
		]]
	}
MainCode VS_hz_weir
	{
		Input = "VS_INPUT_PDXMESH_MAPOBJECT"
		Output = "VS_OUTPUT"
		Code
		[[
			PDX_MAIN
			{
				float4x4 WorldMatrix = UnpackAndGetMapObjectWorldMatrix( Input.Index24_Packed1_Opacity6_Sign1 );
				WorldMatrix[1][3]=GetHeight(float2 (WorldMatrix[0][3],WorldMatrix[2][3]));
				VS_OUTPUT Out = ConvertOutput( StandardVertexShader( PdxMeshConvertInput( Input ), 0/*bone offset not supported*/, WorldMatrix ) );
				Out.InstanceIndex = Input.Index24_Packed1_Opacity6_Sign1;
				
    float2 hzP = float2(WorldMatrix[0][3],WorldMatrix[2][3]);
    bool hzVisible = false;
    if (distance(hzP,float2(12975.5f,1413.5f))<1.0f) hzVisible = GetHeight(float2(12999.5f,1432.5f))<GetWaterHeight()-0.01f;
if (distance(hzP,float2(12909.5f,1794.5f))<1.0f) hzVisible = GetHeight(float2(12931.5f,1803.5f))<GetWaterHeight()-0.01f;
if (distance(hzP,float2(13870.5f,2412.5f))<1.0f) hzVisible = GetHeight(float2(13851.5f,2400.5f))<GetWaterHeight()-0.01f;

    if (!hzVisible) Out.Position=float4(0.0f,0.0f,2.0f,1.0f);
    return Out;
			}
		]]
	}
MainCode VS_hz_alt_weir
	{
		Input = "VS_INPUT_PDXMESHSTANDARD"
		Output = "VS_OUTPUT"
		Code
		[[
			PDX_MAIN
			{
				VS_OUTPUT Out;
				#if defined(CONSTRUCTION_PREVENTION_MIN)||defined(CONSTRUCTION_PREVENTION_MAX)
					//Type SCityGfxConstants
					float4 UserDataRaw0 = Data[Input.InstanceIndices.y + PDXMESH_USER_DATA_OFFSET + 0];
					float Slot =  floor(UserDataRaw0.w);
					float BuildingPercentage = GetBuildingPercentageConstructed(UserDataRaw0.z,Slot);
					#ifdef CONSTRUCTION_PREVENTION_MULT
						BuildingPercentage*=CONSTRUCTION_PREVENTION_MULT; 
					#endif
					Out.Position = vec4(0.0);
					Out.Normal= vec3(0.0);
					Out.Tangent= vec3(0.0);
					Out.Bitangent= vec3(0.0);
					Out.UV0	= vec2(0.0);
					Out.UV1	= vec2(0.0);
					Out.WorldSpacePos = vec3(0.0);
					Out.InstanceIndex = Input.InstanceIndices.y;
					float PositionPercentage = UserDataRaw0.w-Slot;
				#endif
				#if defined(CONSTRUCTION_PREVENTION_MAX)
					if( PositionPercentage >= BuildingPercentage + CONSTRUCTION_PREVENTION_MAX)
					{
						return Out;
					}
				#endif
				#if defined(CONSTRUCTION_PREVENTION_MIN)
					if( PositionPercentage < BuildingPercentage - CONSTRUCTION_PREVENTION_MIN)
					{
						return Out;
					}
				#endif
				Out = ConvertOutput( StandardVertexShader( Input ) );
				Out.InstanceIndex = Input.InstanceIndices.y;
				#ifdef ROTATE_UV
					Out.UV0 = RotateUV( Out.UV0, GetScaledGlobalTime() * ROTATE_UV_SPEED );
				#endif
				#ifdef UV_PULSE
					Out.UV0 = PulseScaleUV( Out.UV0, GetScaledGlobalTime() );
				#endif
				
#if defined(ENABLE_TERRAIN)
    float4x4 WorldMatrix = PdxMeshGetWorldMatrix(Input.InstanceIndices.y);
    float2 hzP = float2(WorldMatrix[0][3],WorldMatrix[2][3]);
    bool hzVisible = false;
    if (distance(hzP,float2(12975.5f,1413.5f))<1.0f) hzVisible = GetHeight(float2(12999.5f,1432.5f))<GetWaterHeight()-0.01f;
if (distance(hzP,float2(12909.5f,1794.5f))<1.0f) hzVisible = GetHeight(float2(12931.5f,1803.5f))<GetWaterHeight()-0.01f;
if (distance(hzP,float2(13870.5f,2412.5f))<1.0f) hzVisible = GetHeight(float2(13851.5f,2400.5f))<GetWaterHeight()-0.01f;

    if (!hzVisible) Out.Position=float4(0.0f,0.0f,2.0f,1.0f);
#else
    Out.Position=float4(0.0f,0.0f,2.0f,1.0f);
#endif
    return Out;
			}
		]]
	}
MainCode VS_hz_weir_shadow
	{
		Input = "VS_INPUT_PDXMESH_MAPOBJECT"
		Output = "VS_OUTPUT_MAPOBJECT_SHADOW"
		Code
		[[
			PDX_MAIN
			{
				float4x4 WorldMatrix = UnpackAndGetMapObjectWorldMatrix( Input.Index24_Packed1_Opacity6_Sign1 );
				WorldMatrix[1][3]=GetHeight(float2 (WorldMatrix[0][3],WorldMatrix[2][3]));
				VS_OUTPUT_PDXMESHSHADOW Shadow = StandardVertexShaderShadow( PdxMeshConvertInput( Input ), 0/*bone offset not supported*/, WorldMatrix ) ;
				VS_OUTPUT_MAPOBJECT_SHADOW Out ;
				Out.Position = Shadow.Position;
				Out.UV = Shadow.UV;
				Out.Index24_Packed1_Opacity6_Sign1 = Input.Index24_Packed1_Opacity6_Sign1;
				
    float2 hzP = float2(WorldMatrix[0][3],WorldMatrix[2][3]);
    bool hzVisible = false;
    if (distance(hzP,float2(12975.5f,1413.5f))<1.0f) hzVisible = GetHeight(float2(12999.5f,1432.5f))<GetWaterHeight()-0.01f;
if (distance(hzP,float2(12909.5f,1794.5f))<1.0f) hzVisible = GetHeight(float2(12931.5f,1803.5f))<GetWaterHeight()-0.01f;
if (distance(hzP,float2(13870.5f,2412.5f))<1.0f) hzVisible = GetHeight(float2(13851.5f,2400.5f))<GetWaterHeight()-0.01f;

    if (!hzVisible) Out.Position=float4(0.0f,0.0f,2.0f,1.0f);
    return Out;
			}
		]]
	}
MainCode VS_hz_alt_weir_shadow
	{
		Input = "VS_INPUT_PDXMESHSTANDARD"
		Output = "VS_OUTPUT_PDXMESHSHADOWSTANDARD"
		Code
		[[
			PDX_MAIN
			{
				VS_OUTPUT_PDXMESHSHADOWSTANDARD Out;
				#if defined(CONSTRUCTION_PREVENTION_MIN)||defined(CONSTRUCTION_PREVENTION_MAX)
					//Type SCityGfxConstants
					float4 UserDataRaw0 = Data[Input.InstanceIndices.y + PDXMESH_USER_DATA_OFFSET + 0];
					float Slot =  floor(UserDataRaw0.w);
					float BuildingPercentage = GetBuildingPercentageConstructed(UserDataRaw0.z,Slot);
					#ifdef CONSTRUCTION_PREVENTION_MULT
						BuildingPercentage*=CONSTRUCTION_PREVENTION_MULT; 
					#endif
					Out.Position = vec4(0.0);
					Out.UV_InstanceIndex= vec3(0.0);
					float PositionPercentage = UserDataRaw0.w-Slot;
				#endif
				#if defined(CONSTRUCTION_PREVENTION_MAX)
					if( PositionPercentage >= BuildingPercentage + CONSTRUCTION_PREVENTION_MAX)
					{
						return Out;
					}
				#endif
				#if defined(CONSTRUCTION_PREVENTION_MIN)
					if( PositionPercentage < BuildingPercentage - CONSTRUCTION_PREVENTION_MIN)
					{
						return Out;
					}
				#endif
				Out = StandardVertexShaderShadow( Input );
				
#if defined(ENABLE_TERRAIN)
    float4x4 WorldMatrix = PdxMeshGetWorldMatrix(Input.InstanceIndices.y);
    float2 hzP = float2(WorldMatrix[0][3],WorldMatrix[2][3]);
    bool hzVisible = false;
    if (distance(hzP,float2(12975.5f,1413.5f))<1.0f) hzVisible = GetHeight(float2(12999.5f,1432.5f))<GetWaterHeight()-0.01f;
if (distance(hzP,float2(12909.5f,1794.5f))<1.0f) hzVisible = GetHeight(float2(12931.5f,1803.5f))<GetWaterHeight()-0.01f;
if (distance(hzP,float2(13870.5f,2412.5f))<1.0f) hzVisible = GetHeight(float2(13851.5f,2400.5f))<GetWaterHeight()-0.01f;

    if (!hzVisible) Out.Position=float4(0.0f,0.0f,2.0f,1.0f);
#else
    Out.Position=float4(0.0f,0.0f,2.0f,1.0f);
#endif
    return Out;
			}
		]]
	}
MainCode VS_hz_yard
	{
		Input = "VS_INPUT_PDXMESH_MAPOBJECT"
		Output = "VS_OUTPUT"
		Code
		[[
			PDX_MAIN
			{
				float4x4 WorldMatrix = UnpackAndGetMapObjectWorldMatrix( Input.Index24_Packed1_Opacity6_Sign1 );
				WorldMatrix[1][3]=GetHeight(float2 (WorldMatrix[0][3],WorldMatrix[2][3]));
				VS_OUTPUT Out = ConvertOutput( StandardVertexShader( PdxMeshConvertInput( Input ), 0/*bone offset not supported*/, WorldMatrix ) );
				Out.InstanceIndex = Input.Index24_Packed1_Opacity6_Sign1;
				
    float2 hzP = float2(WorldMatrix[0][3],WorldMatrix[2][3]);
    bool hzVisible = false;
    
    float3 hzPoint = float3(hzP.x,WorldMatrix[1][3],hzP.y);
    SPhysicalTexel hzTexel = CalculateVirtualLayersPhysicalTexel(hzPoint,0u);
    hzVisible = (GetTopMaterialIndexAt(hzTexel._Position)==74);
    if (!hzVisible) {
        uint hzMip = max(0u,CalculateVirtualLayersDistanceMip(hzPoint));
        SPhysicalTexel hzResident = CalculateVirtualLayersPhysicalTexel(hzPoint,hzMip);
        hzVisible = (GetTopMaterialIndexAt(hzResident._Position)==74);
    }
 
    if (!hzVisible) Out.Position=float4(0.0f,0.0f,2.0f,1.0f);
    return Out;
			}
		]]
	}
MainCode VS_hz_alt_yard
	{
		Input = "VS_INPUT_PDXMESHSTANDARD"
		Output = "VS_OUTPUT"
		Code
		[[
			PDX_MAIN
			{
				VS_OUTPUT Out;
				#if defined(CONSTRUCTION_PREVENTION_MIN)||defined(CONSTRUCTION_PREVENTION_MAX)
					//Type SCityGfxConstants
					float4 UserDataRaw0 = Data[Input.InstanceIndices.y + PDXMESH_USER_DATA_OFFSET + 0];
					float Slot =  floor(UserDataRaw0.w);
					float BuildingPercentage = GetBuildingPercentageConstructed(UserDataRaw0.z,Slot);
					#ifdef CONSTRUCTION_PREVENTION_MULT
						BuildingPercentage*=CONSTRUCTION_PREVENTION_MULT; 
					#endif
					Out.Position = vec4(0.0);
					Out.Normal= vec3(0.0);
					Out.Tangent= vec3(0.0);
					Out.Bitangent= vec3(0.0);
					Out.UV0	= vec2(0.0);
					Out.UV1	= vec2(0.0);
					Out.WorldSpacePos = vec3(0.0);
					Out.InstanceIndex = Input.InstanceIndices.y;
					float PositionPercentage = UserDataRaw0.w-Slot;
				#endif
				#if defined(CONSTRUCTION_PREVENTION_MAX)
					if( PositionPercentage >= BuildingPercentage + CONSTRUCTION_PREVENTION_MAX)
					{
						return Out;
					}
				#endif
				#if defined(CONSTRUCTION_PREVENTION_MIN)
					if( PositionPercentage < BuildingPercentage - CONSTRUCTION_PREVENTION_MIN)
					{
						return Out;
					}
				#endif
				Out = ConvertOutput( StandardVertexShader( Input ) );
				Out.InstanceIndex = Input.InstanceIndices.y;
				#ifdef ROTATE_UV
					Out.UV0 = RotateUV( Out.UV0, GetScaledGlobalTime() * ROTATE_UV_SPEED );
				#endif
				#ifdef UV_PULSE
					Out.UV0 = PulseScaleUV( Out.UV0, GetScaledGlobalTime() );
				#endif
				
#if defined(ENABLE_TERRAIN)
    float4x4 WorldMatrix = PdxMeshGetWorldMatrix(Input.InstanceIndices.y);
    float2 hzP = float2(WorldMatrix[0][3],WorldMatrix[2][3]);
    bool hzVisible = false;
    
    float3 hzPoint = float3(hzP.x,WorldMatrix[1][3],hzP.y);
    SPhysicalTexel hzTexel = CalculateVirtualLayersPhysicalTexel(hzPoint,0u);
    hzVisible = (GetTopMaterialIndexAt(hzTexel._Position)==74);
    if (!hzVisible) {
        uint hzMip = max(0u,CalculateVirtualLayersDistanceMip(hzPoint));
        SPhysicalTexel hzResident = CalculateVirtualLayersPhysicalTexel(hzPoint,hzMip);
        hzVisible = (GetTopMaterialIndexAt(hzResident._Position)==74);
    }
 
    if (!hzVisible) Out.Position=float4(0.0f,0.0f,2.0f,1.0f);
#else
    Out.Position=float4(0.0f,0.0f,2.0f,1.0f);
#endif
    return Out;
			}
		]]
	}
MainCode VS_hz_yard_shadow
	{
		Input = "VS_INPUT_PDXMESH_MAPOBJECT"
		Output = "VS_OUTPUT_MAPOBJECT_SHADOW"
		Code
		[[
			PDX_MAIN
			{
				float4x4 WorldMatrix = UnpackAndGetMapObjectWorldMatrix( Input.Index24_Packed1_Opacity6_Sign1 );
				WorldMatrix[1][3]=GetHeight(float2 (WorldMatrix[0][3],WorldMatrix[2][3]));
				VS_OUTPUT_PDXMESHSHADOW Shadow = StandardVertexShaderShadow( PdxMeshConvertInput( Input ), 0/*bone offset not supported*/, WorldMatrix ) ;
				VS_OUTPUT_MAPOBJECT_SHADOW Out ;
				Out.Position = Shadow.Position;
				Out.UV = Shadow.UV;
				Out.Index24_Packed1_Opacity6_Sign1 = Input.Index24_Packed1_Opacity6_Sign1;
				
    float2 hzP = float2(WorldMatrix[0][3],WorldMatrix[2][3]);
    bool hzVisible = false;
    
    float3 hzPoint = float3(hzP.x,WorldMatrix[1][3],hzP.y);
    SPhysicalTexel hzTexel = CalculateVirtualLayersPhysicalTexel(hzPoint,0u);
    hzVisible = (GetTopMaterialIndexAt(hzTexel._Position)==74);
    if (!hzVisible) {
        uint hzMip = max(0u,CalculateVirtualLayersDistanceMip(hzPoint));
        SPhysicalTexel hzResident = CalculateVirtualLayersPhysicalTexel(hzPoint,hzMip);
        hzVisible = (GetTopMaterialIndexAt(hzResident._Position)==74);
    }
 
    if (!hzVisible) Out.Position=float4(0.0f,0.0f,2.0f,1.0f);
    return Out;
			}
		]]
	}
MainCode VS_hz_alt_yard_shadow
	{
		Input = "VS_INPUT_PDXMESHSTANDARD"
		Output = "VS_OUTPUT_PDXMESHSHADOWSTANDARD"
		Code
		[[
			PDX_MAIN
			{
				VS_OUTPUT_PDXMESHSHADOWSTANDARD Out;
				#if defined(CONSTRUCTION_PREVENTION_MIN)||defined(CONSTRUCTION_PREVENTION_MAX)
					//Type SCityGfxConstants
					float4 UserDataRaw0 = Data[Input.InstanceIndices.y + PDXMESH_USER_DATA_OFFSET + 0];
					float Slot =  floor(UserDataRaw0.w);
					float BuildingPercentage = GetBuildingPercentageConstructed(UserDataRaw0.z,Slot);
					#ifdef CONSTRUCTION_PREVENTION_MULT
						BuildingPercentage*=CONSTRUCTION_PREVENTION_MULT; 
					#endif
					Out.Position = vec4(0.0);
					Out.UV_InstanceIndex= vec3(0.0);
					float PositionPercentage = UserDataRaw0.w-Slot;
				#endif
				#if defined(CONSTRUCTION_PREVENTION_MAX)
					if( PositionPercentage >= BuildingPercentage + CONSTRUCTION_PREVENTION_MAX)
					{
						return Out;
					}
				#endif
				#if defined(CONSTRUCTION_PREVENTION_MIN)
					if( PositionPercentage < BuildingPercentage - CONSTRUCTION_PREVENTION_MIN)
					{
						return Out;
					}
				#endif
				Out = StandardVertexShaderShadow( Input );
				
#if defined(ENABLE_TERRAIN)
    float4x4 WorldMatrix = PdxMeshGetWorldMatrix(Input.InstanceIndices.y);
    float2 hzP = float2(WorldMatrix[0][3],WorldMatrix[2][3]);
    bool hzVisible = false;
    
    float3 hzPoint = float3(hzP.x,WorldMatrix[1][3],hzP.y);
    SPhysicalTexel hzTexel = CalculateVirtualLayersPhysicalTexel(hzPoint,0u);
    hzVisible = (GetTopMaterialIndexAt(hzTexel._Position)==74);
    if (!hzVisible) {
        uint hzMip = max(0u,CalculateVirtualLayersDistanceMip(hzPoint));
        SPhysicalTexel hzResident = CalculateVirtualLayersPhysicalTexel(hzPoint,hzMip);
        hzVisible = (GetTopMaterialIndexAt(hzResident._Position)==74);
    }
 
    if (!hzVisible) Out.Position=float4(0.0f,0.0f,2.0f,1.0f);
#else
    Out.Position=float4(0.0f,0.0f,2.0f,1.0f);
#endif
    return Out;
			}
		]]
	}

	MainCode VS_terrain_chameleon
	{
		Input = "VS_INPUT_PDXMESHSTANDARD"
		Output = "VS_OUTPUT_CHAMELEON"
		Code 
		[[
			PDX_MAIN
			{
			    VS_OUTPUT MeshOut;
                MeshOut = ConvertOutput( StandardVertexShader( Input ) );
				MeshOut.InstanceIndex = Input.InstanceIndices.y;
				
				VS_OUTPUT_CHAMELEON Out;

				Out.WorldSpacePos = MeshOut.WorldSpacePos;
				Out.Position = MeshOut.Position;
				Out.ShadowProj = mul( ShadowMapTextureMatrix, float4( MeshOut.WorldSpacePos, 1.0 ) );
				Out.Normal  = MeshOut.Normal;

				return Out;
			}
		]]
	}

	MainCode VS_terrain_chameleon_mapobject
	{
		Input = "VS_INPUT_PDXMESH_MAPOBJECT"
		Output = "VS_OUTPUT_CHAMELEON"
		Code
		[[
			PDX_MAIN
			{
				float4x4 WorldMatrix = UnpackAndGetMapObjectWorldMatrix( Input.Index24_Packed1_Opacity6_Sign1 );
				 VS_OUTPUT MeshOut = ConvertOutput( StandardVertexShader( PdxMeshConvertInput( Input ), 0/*bone offset not supported*/, WorldMatrix ) );
				MeshOut.InstanceIndex = Input.Index24_Packed1_Opacity6_Sign1;
				
				VS_OUTPUT_CHAMELEON Out;

				Out.WorldSpacePos = MeshOut.WorldSpacePos;
				Out.Position = MeshOut.Position;
				Out.ShadowProj = mul( ShadowMapTextureMatrix, float4( MeshOut.WorldSpacePos, 1.0 ) );
				Out.Normal  = MeshOut.Normal;

				return Out;
			}
		]]
	}
} 

PixelShader =
{
	MainCode PS_terrain_chameleon
	{
	
		Input = "VS_OUTPUT_CHAMELEON"
		Output = "PS_OUTPUT"
		Code
		[[	
			void CropToWorldSize( in VS_OUTPUT_TERRAIN Input )
			{
				float LerpFactor = saturate( ( Input.Position.z - 0.9 ) * 10.0 );
				clip( vec2(1.0) - ( Input.WorldSpacePos.xz - float2( lerp( 0.1, 2.0, LerpFactor ), 0.0 ) ) * _InvTerrainSize );
			}
			
			PDX_MAIN
			{
				VS_OUTPUT_TERRAIN InputTerrain;
				InputTerrain.Position = Input.Position;
				InputTerrain.WorldSpacePos	= Input.WorldSpacePos;
				InputTerrain.ShadowProj =  Input.ShadowProj;
				CropToWorldSize( InputTerrain );
				return TerrainShader( InputTerrain, Input.Normal );
			}
		]]
	}
}

###############################################
# STANDARD
###############################################
Effect standard_minimal
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "TERRAIN" }
}
Effect standard_minimalShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "TERRAIN" }
}

Effect standard
{
	VertexShader = "VS_hz_city"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "TERRAIN" "GRADIENT_BORDERS" "TERRAIN" "CITY_GRADIENT" }
}
Effect standardShadow
{
	VertexShader = "VS_hz_city_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "TERRAIN" }
}

Effect standard_no_city
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "TERRAIN" "GRADIENT_BORDERS" }
}
Effect standard_no_cityShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "TERRAIN" }
}

Effect standard_two_sided
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	RasterizerState = RasterizerState_two_sided
	Defines = { "TERRAIN" }
}
Effect standard_two_sidedShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState_two_sided
	Defines = { "TERRAIN" }
}

Effect standard_atlas
{
	VertexShader = "VS_hz_city"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "ATLAS" "CITY_GRADIENT" "TERRAIN" "ENABLE_SNOW" }
}
Effect standard_atlasShadow
{
	VertexShader = "VS_hz_city_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "TERRAIN" }
}

Effect standard_atlas_no_colors
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "ATLAS" "TERRAIN" "PDX_MESH_SNAP_VERTICES_TO_TERRAIN" "ENABLE_SNOW"
		"LIGHT_INTENSITY_FACTOR 0.1"
		"CUBEMAP_INTENSITY_FACTOR 8"
		"ROUGHTNESS_FACTOR 0.5"
	}
}
Effect standard_atlas_no_colorsShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "TERRAIN" "PDX_MESH_SNAP_VERTICES_TO_TERRAIN" }
}

Effect standard_atlas_two_sided
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "ATLAS" "GRADIENT_BORDERS" "TERRAIN" }
	RasterizerState = RasterizerState_two_sided
}
Effect standard_atlas_two_sidedShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState_two_sided
	Defines = { "TERRAIN" }
}

Effect standard_snow
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_SNOW" "GRADIENT_BORDERS" "TERRAIN" }
}
Effect standard_snowShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "TERRAIN" }
}

Effect standard_snow_two_sided
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_SNOW" "GRADIENT_BORDERS" "TERRAIN" }
	RasterizerState = RasterizerState_two_sided
}
Effect standard_snow_two_sidedShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState_two_sided
	Defines = { "TERRAIN" }
}

Effect standard_usercolor_noterrain
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "USER_COLOR" }
}
Effect standard_usercolor_noterrainShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "USER_COLOR" }
}

Effect standard_usercolor
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "USER_COLOR" "TERRAIN" }
}
Effect standard_usercolorShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "USER_COLOR" "TERRAIN" }
}

Effect standard_usercolor_two_sided
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "USER_COLOR" "TERRAIN" }
	RasterizerState = RasterizerState_two_sided
}
Effect standard_usercolor_two_sidedShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState_two_sided
	Defines = { "USER_COLOR" "TERRAIN" }
}

Effect material_test
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "NORMAL_UV_SET Input.UV1" "DIFFUSE_UV_SET Input.UV1" "TERRAIN" }
}
Effect material_test_two_sided
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "NORMAL_UV_SET Input.UV1" "DIFFUSE_UV_SET Input.UV1" "TERRAIN" }
	RasterizerState = RasterizerState_two_sided
}


###############################################
# FLAGS
###############################################

Effect standard_flag
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "FLAG" "TERRAIN" "GRADIENT_BORDERS"
		"LIGHT_INTENSITY_FACTOR 0.1"
		"CUBEMAP_INTENSITY_FACTOR 8"
		"ROUGHTNESS_FACTOR 0.5"
	}
}
Effect standard_flagShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "FLAG" "TERRAIN" }
}

Effect standard_flag_two_sided
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "FLAG" "TERRAIN" "GRADIENT_BORDERS"
		"LIGHT_INTENSITY_FACTOR 0.1"
		"CUBEMAP_INTENSITY_FACTOR 8"
		"ROUGHTNESS_FACTOR 0.5"
	}
	RasterizerState = RasterizerState_two_sided
}
Effect standard_flag_two_sidedShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState_two_sided
	Defines = { "FLAG" "TERRAIN" }
}

Effect standard_usercolor_flag
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "USER_COLOR" "FLAG" "TERRAIN" "GRADIENT_BORDERS"
		"LIGHT_INTENSITY_FACTOR 0.1"
		"CUBEMAP_INTENSITY_FACTOR 8"
		"ROUGHTNESS_FACTOR 0.5"
	}
}
Effect standard_usercolor_flagShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "USER_COLOR" "FLAG" "TERRAIN" }
}

Effect standard_usercolor_flag_two_sided
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "USER_COLOR" "FLAG" "TERRAIN" "GRADIENT_BORDERS"
		"LIGHT_INTENSITY_FACTOR 0.1"
		"CUBEMAP_INTENSITY_FACTOR 8"
		"ROUGHTNESS_FACTOR 0.5"
	}
	RasterizerState = RasterizerState_two_sided
}
Effect standard_usercolor_flag_two_sidedShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState_two_sided
	Defines = { "USER_COLOR" "FLAG" "TERRAIN" }
}

Effect standard_waving_flag
{
	VertexShader = "VS_sine_animation"
	PixelShader = "PS_standard"
	Defines = { "FLAG" "TERRAIN"
		"LIGHT_INTENSITY_FACTOR 0.1"
		"CUBEMAP_INTENSITY_FACTOR 8"
		"ROUGHTNESS_FACTOR 0.5"
	}
}
Effect standard_waving_flagShadow
{
	VertexShader = "VS_sine_animation_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "FLAG" "TERRAIN" }
}

Effect standard_waving_flag_two_sided
{
	VertexShader = "VS_sine_animation"
	PixelShader = "PS_standard"
	Defines = { "FLAG" "TERRAIN"
		"LIGHT_INTENSITY_FACTOR 0.1"
		"CUBEMAP_INTENSITY_FACTOR 8"
		"ROUGHTNESS_FACTOR 0.5"
	}
	RasterizerState = RasterizerState_two_sided
}
Effect standard_waving_flag_two_sidedShadow
{
	VertexShader = "VS_sine_animation_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState_two_sided
	Defines = { "FLAG" "TERRAIN" }
}


###############################################
# BUILDINGS
###############################################

Effect building_atlas
{
	VertexShader = "VS_hz_city"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "ATLAS" "GRADIENT_BORDERS" "TERRAIN" "CITY_GRADIENT" }
}
Effect building_atlasShadow
{
	VertexShader = "VS_hz_city_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "TERRAIN" }
}

Effect building_atlas_two_sided
{
	VertexShader = "VS_hz_city"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "ATLAS" "GRADIENT_BORDERS" "TERRAIN" "CITY_GRADIENT" }
	RasterizerState = RasterizerState_two_sided
}
Effect building_atlas_two_sidedShadow
{
	VertexShader = "VS_hz_city_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "TERRAIN" }
	RasterizerState = RasterizerState_two_sided
}

Effect standard_building
{
	VertexShader = "VS_hz_city"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "ENABLE_SNOW" "GRADIENT_BORDERS" "CITY_GRADIENT" "TERRAIN" }
}
Effect standard_buildingShadow
{
	VertexShader = "VS_hz_city_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "TERRAIN" }
}

Effect standard_building_two_sided
{
	VertexShader = "VS_hz_city"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "ENABLE_SNOW" "GRADIENT_BORDERS" "TERRAIN" "CITY_GRADIENT" }
	RasterizerState = RasterizerState_two_sided
}
Effect standard_building_two_sidedShadow
{
	VertexShader = "VS_hz_city_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState_two_sided
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "TERRAIN" }
}

Effect standard_floppy_building
{
	VertexShader = "VS_floppy_mesh"
	PixelShader = "PS_standard"
	Defines = { "ATLAS" "ENABLE_SNOW" "GRADIENT_BORDERS" "CITY_GRADIENT" "TERRAIN" "PDX_MESH_SNAP_MESH_TO_TERRAIN" }
}
Effect standard_floppy_buildingShadow
{
	VertexShader = "VS_floppy_mesh_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "TERRAIN" "PDX_MESH_SNAP_MESH_TO_TERRAIN" }
}

# --- Buildings under construction (floppy) ---

Effect standard_floppy_in_construction_building1
{
	VertexShader = "VS_floppy_mesh"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_SNOW" "GRADIENT_BORDERS" "CITY_GRADIENT" "TERRAIN" "PDX_MESH_SNAP_MESH_TO_TERRAIN"
		"CONSTRUCTION_PREVENTION_MAX 0.075"
		"CONSTRUCTION_PREVENTION_MIN 0.0"
		"CONSTRUCTION_PREVENTION_MULT 1.00"
	}
}
Effect standard_floppy_in_construction_building1Shadow
{
	VertexShader = "VS_floppy_mesh_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "TERRAIN" "PDX_MESH_SNAP_MESH_TO_TERRAIN"
		"CONSTRUCTION_PREVENTION_MAX 0.075"
		"CONSTRUCTION_PREVENTION_MIN 0.0"
		"CONSTRUCTION_PREVENTION_MULT 1.00"
	}
}

Effect standard_floppy_in_construction_building2
{
	VertexShader = "VS_floppy_mesh"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_SNOW" "GRADIENT_BORDERS" "CITY_GRADIENT" "TERRAIN" "PDX_MESH_SNAP_MESH_TO_TERRAIN"
		"CONSTRUCTION_PREVENTION_MAX 0.0"
		"CONSTRUCTION_PREVENTION_MIN 0.075"
		"CONSTRUCTION_PREVENTION_MULT 1.00"
	}
}
Effect standard_floppy_in_construction_building2Shadow
{
	VertexShader = "VS_floppy_mesh_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "TERRAIN" "PDX_MESH_SNAP_MESH_TO_TERRAIN"
		"CONSTRUCTION_PREVENTION_MAX 0.0"
		"CONSTRUCTION_PREVENTION_MIN 0.075"
		"CONSTRUCTION_PREVENTION_MULT 1.00"
	}
}

Effect standard_floppy_in_construction_building3
{
	VertexShader = "VS_floppy_mesh"
	PixelShader = "PS_standard"
	Defines = { "ATLAS" "ENABLE_SNOW" "GRADIENT_BORDERS" "CITY_GRADIENT" "TERRAIN" "PDX_MESH_SNAP_MESH_TO_TERRAIN"
		"CONSTRUCTION_PREVENTION_MAX -0.075"
		"CONSTRUCTION_PREVENTION_MULT 1.00"
	}
}
Effect standard_floppy_in_construction_building3Shadow
{
	VertexShader = "VS_floppy_mesh_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "TERRAIN" "PDX_MESH_SNAP_MESH_TO_TERRAIN"
		"CONSTRUCTION_PREVENTION_MAX -0.075"
		"CONSTRUCTION_PREVENTION_MULT 1.00"
	}
}

# --- Buildings under construction (standard) ---

Effect standard_building_in_construction1
{
	VertexShader = "VS_hz_city"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "ENABLE_SNOW" "GRADIENT_BORDERS" "CITY_GRADIENT" "TERRAIN"
		"CONSTRUCTION_PREVENTION_MAX 0.075"
		"CONSTRUCTION_PREVENTION_MIN 0.0"
		"CONSTRUCTION_PREVENTION_MULT 1.00"
	}
}
Effect standard_building_in_construction1Shadow
{
	VertexShader = "VS_hz_city_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "TERRAIN"
		"CONSTRUCTION_PREVENTION_MAX 0.075"
		"CONSTRUCTION_PREVENTION_MIN 0.0"
		"CONSTRUCTION_PREVENTION_MULT 1.00"
	}
}

Effect standard_building_in_construction2
{
	VertexShader = "VS_hz_city"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "ENABLE_SNOW" "GRADIENT_BORDERS" "CITY_GRADIENT" "TERRAIN"
		"CONSTRUCTION_PREVENTION_MAX 0.0"
		"CONSTRUCTION_PREVENTION_MIN 0.075"
		"CONSTRUCTION_PREVENTION_MULT 1.00"
	}
}
Effect standard_building_in_construction2Shadow
{
	VertexShader = "VS_hz_city_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "TERRAIN"
		"CONSTRUCTION_PREVENTION_MAX 0.0"
		"CONSTRUCTION_PREVENTION_MIN 0.075"
		"CONSTRUCTION_PREVENTION_MULT 1.00"
	}
}

Effect standard_building_in_construction3
{
	VertexShader = "VS_hz_city"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "ENABLE_SNOW" "GRADIENT_BORDERS" "CITY_GRADIENT" "TERRAIN"
		"CONSTRUCTION_PREVENTION_MAX -0.075"
		"CONSTRUCTION_PREVENTION_MULT 1.00"
	}
}
Effect standard_building_in_construction3Shadow
{
	VertexShader = "VS_hz_city_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "TERRAIN"
		"CONSTRUCTION_PREVENTION_MAX -0.075"
		"CONSTRUCTION_PREVENTION_MULT 1.00"
	}
}

# --- Buildings (map object) ---

Effect standard_building_mapobject
{
	VertexShader = "VS_hz_settled_map"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "ENABLE_SNOW" "GRADIENT_BORDERS" "TERRAIN" "CITY_GRADIENT" }
}
Effect standard_buildingShadow_mapobject
{
	VertexShader = "VS_hz_settled_map_shadow"
	PixelShader = "PS_jomini_mapobject_shadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "TERRAIN" }
}

Effect standard_building_two_sided_mapobject
{
	VertexShader = "VS_hz_settled_map"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "ENABLE_SNOW" "GRADIENT_BORDERS" "TERRAIN" "CITY_GRADIENT" }
	RasterizerState = RasterizerState_two_sided
}
Effect standard_building_two_sidedShadow_mapobject
{
	VertexShader = "VS_hz_settled_map_shadow"
	PixelShader = "PS_jomini_mapobject_shadow"
	RasterizerState = ShadowRasterizerState_two_sided
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "TERRAIN" }
}


###############################################
# SHIPS
###############################################

Effect ship_hull
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "SHIP" "HULL" "UNIQUE_UV_SET" "TERRAIN"
		"LIGHT_INTENSITY_FACTOR 0.1"
		"CUBEMAP_INTENSITY_FACTOR 8"
		"ROUGHTNESS_FACTOR 0.5"
		"RIM_INTENSITY_FACTOR 20.0"
	}
}
Effect ship_hullShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "SHIP" "HULL" "UNIQUE_UV_SET" "TERRAIN" }
	RasterizerState = ShadowRasterizerState
}

Effect ship_hull_two_sided
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "SHIP" "HULL" "UNIQUE_UV_SET" "TERRAIN"
		"LIGHT_INTENSITY_FACTOR 0.1"
		"CUBEMAP_INTENSITY_FACTOR 8"
		"ROUGHTNESS_FACTOR 0.5"
		"RIM_INTENSITY_FACTOR 20.0"
	}
	RasterizerState = ShadowRasterizerState_two_sided
}
Effect ship_hull_two_sidedShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "SHIP" "HULL" "UNIQUE_UV_SET" "TERRAIN" }
	RasterizerState = ShadowRasterizerState_two_sided
}

Effect ship_flag
{
	VertexShader = "VS_sine_animation"
	PixelShader = "PS_standard"
	Defines = { "SHIP" "FLAG" "UNIT_BUFFERS" "TERRAIN"
		"LIGHT_INTENSITY_FACTOR 0.1"
		"CUBEMAP_INTENSITY_FACTOR 8"
		"ROUGHTNESS_FACTOR 0.5"
		"RIM_INTENSITY_FACTOR 20.0"
	}
}
Effect ship_flagShadow
{
	VertexShader = "VS_sine_animation_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "SHIP" "FLAG" "UNIT_BUFFERS" "TERRAIN" }
	RasterizerState = ShadowRasterizerState
}

Effect ship_flag_two_sided
{
	VertexShader = "VS_sine_animation"
	PixelShader = "PS_standard"
	Defines = { "SHIP" "FLAG" "UNIT_BUFFERS" "TERRAIN"
		"LIGHT_INTENSITY_FACTOR 0.1"
		"CUBEMAP_INTENSITY_FACTOR 8"
		"ROUGHTNESS_FACTOR 0.5"
		"RIM_INTENSITY_FACTOR 20.0"
	}
	RasterizerState = RasterizerState_two_sided
}
Effect ship_flag_two_sidedShadow
{
	VertexShader = "VS_sine_animation_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "SHIP" "FLAG" "UNIT_BUFFERS" "TERRAIN" }
	RasterizerState = ShadowRasterizerState_two_sided
}

Effect ship_sail
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "SHIP" "SAIL" "UNIT_BUFFERS" "TERRAIN"
		"LIGHT_INTENSITY_FACTOR 0.1"
		"CUBEMAP_INTENSITY_FACTOR 8"
		"ROUGHTNESS_FACTOR 0.5"
		"RIM_INTENSITY_FACTOR 20.0"
	}
}
Effect ship_sailShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "SHIP" "SAIL" "UNIT_BUFFERS" "TERRAIN" }
	RasterizerState = ShadowRasterizerState
}

Effect ship_sail_two_sided
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "SHIP" "SAIL" "UNIT_BUFFERS" "TERRAIN"
		"LIGHT_INTENSITY_FACTOR 0.1"
		"CUBEMAP_INTENSITY_FACTOR 8"
		"ROUGHTNESS_FACTOR 0.5"
		"RIM_INTENSITY_FACTOR 20.0"
	}
	RasterizerState = RasterizerState_two_sided
}
Effect ship_sail_two_sidedShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "SHIP" "SAIL" "UNIT_BUFFERS" "TERRAIN" }
	RasterizerState = ShadowRasterizerState_two_sided
}

Effect ship_ensign
{
	VertexShader = "VS_sine_animation"
	PixelShader = "PS_standard"
	Defines = { "SHIP" "ENSIGN" "FLAG" "UNIT_BUFFERS" "TERRAIN"
		"LIGHT_INTENSITY_FACTOR 0.1"
		"CUBEMAP_INTENSITY_FACTOR 8"
		"ROUGHTNESS_FACTOR 0.5"
		"RIM_INTENSITY_FACTOR 20.0"
	}
}
Effect ship_ensignShadow
{
	VertexShader = "VS_sine_animation_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "SHIP" "ENSIGN" "FLAG" "UNIT_BUFFERS" "TERRAIN" }
	RasterizerState = ShadowRasterizerState
}

Effect ship_ensign_two_sided
{
	VertexShader = "VS_sine_animation"
	PixelShader = "PS_standard"
	Defines = { "SHIP" "ENSIGN" "FLAG" "UNIT_BUFFERS" "TERRAIN"
		"LIGHT_INTENSITY_FACTOR 0.1"
		"CUBEMAP_INTENSITY_FACTOR 8"
		"ROUGHTNESS_FACTOR 0.5"
		"RIM_INTENSITY_FACTOR 20.0"
	}
	RasterizerState = RasterizerState_two_sided
}
Effect ship_ensign_two_sidedShadow
{
	VertexShader = "VS_sine_animation_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "SHIP" "ENSIGN" "FLAG" "UNIT_BUFFERS" "TERRAIN" }
	RasterizerState = ShadowRasterizerState_two_sided
}

Effect ship_pennant
{
	VertexShader = "VS_sine_animation"
	PixelShader = "PS_standard"
	Defines = { "SHIP" "FLAG" "PENNANT" "UNIT_BUFFERS" "TERRAIN"
		"LIGHT_INTENSITY_FACTOR 0.1"
		"CUBEMAP_INTENSITY_FACTOR 8"
		"ROUGHTNESS_FACTOR 0.5"
		"RIM_INTENSITY_FACTOR 20.0"
	}
}
Effect ship_pennantShadow
{
	VertexShader = "VS_sine_animation_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "SHIP" "FLAG" "PENNANT" "UNIT_BUFFERS" "TERRAIN" }
	RasterizerState = ShadowRasterizerState
}

Effect ship_pennant_two_sided
{
	VertexShader = "VS_sine_animation"
	PixelShader = "PS_standard"
	Defines = { "SHIP" "FLAG" "PENNANT" "UNIT_BUFFERS" "TERRAIN"
		"LIGHT_INTENSITY_FACTOR 0.1"
		"CUBEMAP_INTENSITY_FACTOR 8"
		"ROUGHTNESS_FACTOR 0.5"
		"RIM_INTENSITY_FACTOR 20.0"
	}
	RasterizerState = RasterizerState_two_sided
}
Effect ship_pennant_two_sidedShadow
{
	VertexShader = "VS_sine_animation_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "SHIP" "FLAG" "PENNANT" "UNIT_BUFFERS" "TERRAIN" }
	RasterizerState = ShadowRasterizerState_two_sided
}


###############################################
# MAP OBJECTS
###############################################

Effect standard_mapobject
{
	VertexShader = "VS_hz_settled_map"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "GRADIENT_BORDERS" "TERRAIN" }
}
Effect standardShadow_mapobject
{
	VertexShader = "VS_hz_settled_map_shadow"
	PixelShader = "PS_jomini_mapobject_shadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "TERRAIN" }
}

Effect standard_two_sided_mapobject
{
	VertexShader = "VS_mapobject"
	PixelShader = "PS_standard"
	Defines = { "GRADIENT_BORDERS" "TERRAIN" }
	RasterizerState = RasterizerState_two_sided
}
Effect standard_two_sidedShadow_mapobject
{
	VertexShader = "VS_mapobject_shadow"
	PixelShader = "PS_jomini_mapobject_shadow"
	RasterizerState = ShadowRasterizerState_two_sided
	Defines = { "TERRAIN" }
}

Effect standard_snow_mapobject
{
	VertexShader = "VS_mapobject"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_SNOW" "GRADIENT_BORDERS" "TERRAIN" }
}
Effect standard_snowShadow_mapobject
{
	VertexShader = "VS_mapobject_shadow"
	PixelShader = "PS_jomini_mapobject_shadow"
	Defines = { "TERRAIN" }
	RasterizerState = ShadowRasterizerState
}

Effect standard_snow_two_sided_mapobject
{
	VertexShader = "VS_mapobject"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_SNOW" "GRADIENT_BORDERS" "TERRAIN" }
	RasterizerState = RasterizerState_two_sided
}
Effect standard_snow_two_sidedShadow_mapobject
{
	VertexShader = "VS_mapobject_shadow"
	PixelShader = "PS_jomini_mapobject_shadow"
	RasterizerState = ShadowRasterizerState_two_sided
	Defines = { "TERRAIN" }
}

Effect standard_alpha_blend_mapobject
{
	VertexShader = "VS_mapobject"
	PixelShader = "PS_standard"
	BlendState = "alpha_blend"
	Defines = { "IS_ALPHA_BLEND" "GRADIENT_BORDERS" "TERRAIN" }
}
Effect standard_alpha_blendShadow_mapobject
{
	VertexShader = "VS_mapobject_shadow"
	PixelShader = "PS_jomini_mapobject_shadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "IS_ALPHA_BLEND" "GRADIENT_BORDERS" "TERRAIN" }
}

Effect standard_alpha_blend_two_sided_mapobject
{
	VertexShader = "VS_mapobject"
	PixelShader = "PS_standard"
	BlendState = "alpha_blend"
	Defines = { "IS_ALPHA_BLEND" "GRADIENT_BORDERS" "TERRAIN" }
	RasterizerState = RasterizerState_two_sided
}
Effect standard_alpha_blend_two_sidedShadow_mapobject
{
	VertexShader = "VS_mapobject_shadow"
	PixelShader = "PS_jomini_mapobject_shadow"
	RasterizerState = ShadowRasterizerState_two_sided
	Defines = { "IS_ALPHA_BLEND" "GRADIENT_BORDERS" "TERRAIN" }
}

Effect standard_atlas_mapobject
{
	VertexShader = "VS_hz_settled_map"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "ATLAS" "GRADIENT_BORDERS" "TERRAIN" }
}
Effect standard_atlasShadow_mapobject
{
	VertexShader = "VS_hz_settled_map_shadow"
	PixelShader = "PS_jomini_mapobject_shadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "TERRAIN" }
}

Effect standard_atlas_two_sided_mapobject
{
	VertexShader = "VS_mapobject"
	PixelShader = "PS_standard"
	Defines = { "ATLAS" "GRADIENT_BORDERS" "TERRAIN" }
	RasterizerState = RasterizerState_two_sided
}
Effect standard_atlas_two_sidedShadow_mapobject
{
	VertexShader = "VS_mapobject_shadow"
	PixelShader = "PS_jomini_mapobject_shadow"
	RasterizerState = ShadowRasterizerState_two_sided
	Defines = { "TERRAIN" }
}

Effect standard_atlas_use_country_colors_mapobject
{
	VertexShader = "VS_mapobject"
	PixelShader = "PS_standard"
	Defines = { "ATLAS" "GRADIENT_BORDERS" "TERRAIN" "REPAINT_BUILIDNG_COUNTRY_COLORS" }
}
Effect standard_atlas_use_country_colorsShadow_mapobject
{
	VertexShader = "VS_mapobject_shadow"
	PixelShader = "PS_jomini_mapobject_shadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "TERRAIN" }
}

Effect standard_atlas_two_sided_use_country_colors_mapobject
{
	VertexShader = "VS_mapobject"
	PixelShader = "PS_standard"
	Defines = { "ATLAS" "GRADIENT_BORDERS" "TERRAIN" "REPAINT_BUILIDNG_COUNTRY_COLORS" }
	RasterizerState = RasterizerState_two_sided
}
Effect standard_atlas_two_sided_use_country_colorsShadow_mapobject
{
	VertexShader = "VS_mapobject_shadow"
	PixelShader = "PS_jomini_mapobject_shadow"
	RasterizerState = ShadowRasterizerState_two_sided
	Defines = { "TERRAIN" }
}


###############################################
# BRIDGE
###############################################

Effect bridge
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "BRIDGE" "ENABLE_SNOW" "TERRAIN" }
}
Effect bridge_shadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "BRIDGE" "TERRAIN" }
}

Effect bridge_two_sided
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "BRIDGE" "ENABLE_SNOW" "TERRAIN" }
	RasterizerState = RasterizerState_two_sided
}
Effect bridge_two_sided_shadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState_two_sided
	Defines = { "BRIDGE" "TERRAIN" }
}


###############################################
# SNAP TO TERRAIN
###############################################

Effect snap_to_terrain_no_deform
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "PDX_MESH_SNAP_MESH_TO_TERRAIN" "GRADIENT_BORDERS" "TERRAIN" }
}
Effect snap_to_terrain_no_deformShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "PDX_MESH_SNAP_MESH_TO_TERRAIN" "TERRAIN" }
}

Effect snap_to_terrain_no_deform_two_sided
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "PDX_MESH_SNAP_MESH_TO_TERRAIN" "GRADIENT_BORDERS" "TERRAIN" }
	RasterizerState = RasterizerState_two_sided
}
Effect snap_to_terrain_no_deform_two_sidedShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "PDX_MESH_SNAP_MESH_TO_TERRAIN" "TERRAIN" }
	RasterizerState = ShadowRasterizerState_two_sided
}

Effect snap_to_terrain_no_deform_mapobject
{
	VertexShader = "VS_mapobject"
	PixelShader = "PS_standard"
	Defines = { "PDX_MESH_SNAP_MESH_TO_TERRAIN" "GRADIENT_BORDERS" "TERRAIN" }
}
Effect snap_to_terrain_no_deformShadow_mapobject
{
	VertexShader = "VS_mapobject_shadow"
	PixelShader = "PS_jomini_mapobject_shadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "PDX_MESH_SNAP_MESH_TO_TERRAIN" "TERRAIN" }
}

Effect snap_to_terrain_no_deform_two_sided_mapobject
{
	VertexShader = "VS_mapobject"
	PixelShader = "PS_standard"
	Defines = { "PDX_MESH_SNAP_MESH_TO_TERRAIN" "GRADIENT_BORDERS" "TERRAIN" }
	RasterizerState = RasterizerState_two_sided
}
Effect snap_to_terrain_no_deform_two_sidedShadow_mapobject
{
	VertexShader = "VS_mapobject_shadow"
	PixelShader = "PS_jomini_mapobject_shadow"
	Defines = { "PDX_MESH_SNAP_MESH_TO_TERRAIN" "TERRAIN" }
	RasterizerState = ShadowRasterizerState_two_sided
}

Effect snap_to_terrain
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "PDX_MESH_SNAP_VERTICES_TO_TERRAIN" "GRADIENT_BORDERS" "ENABLE_SNOW" "TERRAIN" }
}
Effect snap_to_terrainShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "PDX_MESH_SNAP_VERTICES_TO_TERRAIN" "TERRAIN" }
	RasterizerState = ShadowRasterizerState
}

Effect snap_to_terrain_two_sided
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "PDX_MESH_SNAP_VERTICES_TO_TERRAIN" "GRADIENT_BORDERS" "ENABLE_SNOW" "TERRAIN" }
	RasterizerState = RasterizerState_two_sided
}
Effect snap_to_terrain_two_sidedShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "PDX_MESH_SNAP_VERTICES_TO_TERRAIN" "TERRAIN" }
	RasterizerState = ShadowRasterizerState_two_sided
}

Effect snap_to_terrain_alpha_to_coverage
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	BlendState = "alpha_to_coverage"
	Defines = { "PDX_MESH_SNAP_VERTICES_TO_TERRAIN" "GRADIENT_BORDERS" "ENABLE_SNOW" "TERRAIN" }
}
Effect snap_to_terrain_alpha_to_coverageShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshAlphaBlendShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "PDX_MESH_SNAP_VERTICES_TO_TERRAIN" "TERRAIN" }
}

Effect snap_to_terrain_alpha_to_coverage_two_sided
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	BlendState = "alpha_to_coverage"
	Defines = { "PDX_MESH_SNAP_VERTICES_TO_TERRAIN" "GRADIENT_BORDERS" "ENABLE_SNOW" "TERRAIN" }
	RasterizerState = RasterizerState_two_sided
}
Effect snap_to_terrain_alpha_to_coverage_two_sidedShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshAlphaBlendShadow"
	RasterizerState = ShadowRasterizerState_two_sided
	Defines = { "PDX_MESH_SNAP_VERTICES_TO_TERRAIN" "TERRAIN" }
}

Effect snap_to_terrain_atlas
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "ATLAS" "PDX_MESH_SNAP_VERTICES_TO_TERRAIN_CLAMPED" "ENABLE_SNOW" "GRADIENT_BORDERS" "TERRAIN" }
}
Effect snap_to_terrain_atlasShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "PDX_MESH_SNAP_VERTICES_TO_TERRAIN_CLAMPED" "TERRAIN" }
	RasterizerState = ShadowRasterizerState
}

Effect snap_to_terrain_atlas_two_sided
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "ATLAS" "PDX_MESH_SNAP_VERTICES_TO_TERRAIN_CLAMPED" "ENABLE_SNOW" "GRADIENT_BORDERS" "TERRAIN" }
	RasterizerState = RasterizerState_two_sided
}
Effect snap_to_terrain_atlas_two_sidedShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "PDX_MESH_SNAP_VERTICES_TO_TERRAIN_CLAMPED" "TERRAIN" }
	RasterizerState = ShadowRasterizerState_two_sided
}

Effect snap_to_terrain_building_atlas
{
	VertexShader = "VS_hz_city"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "ATLAS" "PDX_MESH_SNAP_VERTICES_TO_TERRAIN_CLAMPED" "ENABLE_SNOW" "GRADIENT_BORDERS" "TERRAIN" "CITY_GRADIENT" }
}
Effect snap_to_terrain_building_atlasShadow
{
	VertexShader = "VS_hz_city_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "PDX_MESH_SNAP_VERTICES_TO_TERRAIN_CLAMPED" "TERRAIN" }
	RasterizerState = ShadowRasterizerState
}

Effect snap_to_terrain_building_atlas_two_sided
{
	VertexShader = "VS_hz_city"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "ATLAS" "PDX_MESH_SNAP_VERTICES_TO_TERRAIN_CLAMPED" "ENABLE_SNOW" "GRADIENT_BORDERS" "TERRAIN" "CITY_GRADIENT" }
	RasterizerState = RasterizerState_two_sided
}
Effect snap_to_terrain_building_atlas_two_sidedShadow
{
	VertexShader = "VS_hz_city_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "PDX_MESH_SNAP_VERTICES_TO_TERRAIN_CLAMPED" "TERRAIN" }
	RasterizerState = ShadowRasterizerState_two_sided
}

Effect snap_to_terrain_atlas_use_country_colors
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "ATLAS" "PDX_MESH_SNAP_VERTICES_TO_TERRAIN_CLAMPED" "ENABLE_SNOW" "GRADIENT_BORDERS" "TERRAIN" "REPAINT_BUILIDNG_COUNTRY_COLORS" }
}
Effect snap_to_terrain_atlas_use_country_colorsShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "PDX_MESH_SNAP_VERTICES_TO_TERRAIN_CLAMPED" "TERRAIN" }
	RasterizerState = ShadowRasterizerState
}

Effect snap_to_terrain_atlas_use_country_colors_two_sided
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "ATLAS" "PDX_MESH_SNAP_VERTICES_TO_TERRAIN_CLAMPED" "ENABLE_SNOW" "GRADIENT_BORDERS" "TERRAIN" "REPAINT_BUILIDNG_COUNTRY_COLORS" }
	RasterizerState = RasterizerState_two_sided
}
Effect snap_to_terrain_atlas_use_country_colors_two_sidedShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "PDX_MESH_SNAP_VERTICES_TO_TERRAIN_CLAMPED" "TERRAIN" }
	RasterizerState = ShadowRasterizerState_two_sided
}


###############################################
# COUNTRY COLORS (REPAINT)
###############################################

Effect standard_atlas_use_country_colors
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "ATLAS" "GRADIENT_BORDERS" "TERRAIN" "REPAINT_BUILIDNG_COUNTRY_COLORS" }
}
Effect standard_atlas_use_country_colorsShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "TERRAIN" }
}

Effect standard_atlas_use_country_colors_two_sided
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "ATLAS" "GRADIENT_BORDERS" "TERRAIN" "REPAINT_BUILIDNG_COUNTRY_COLORS" }
	RasterizerState = RasterizerState_two_sided
}
Effect standard_atlas_use_country_colors_two_sidedShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState_two_sided
	Defines = { "TERRAIN" }
}


###############################################
# ATLAS POLITICAL FIX
###############################################

Effect atlas_political_fix
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "ATLAS" "ENABLE_SNOW" "GRADIENT_BORDERS" "TERRAIN" }
}
Effect atlas_political_fixShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "TERRAIN" }
	RasterizerState = ShadowRasterizerState
}

Effect atlas_political_fix_city_gradient
{
	VertexShader = "VS_hz_city"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "ATLAS" "ENABLE_SNOW" "GRADIENT_BORDERS" "TERRAIN" "CITY_GRADIENT" }
}
Effect atlas_political_fix_city_gradientShadow
{
	VertexShader = "VS_hz_city_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "TERRAIN" }
	RasterizerState = ShadowRasterizerState
}

Effect atlas_political_fix_two_sided
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "ATLAS" "ENABLE_SNOW" "GRADIENT_BORDERS" "TERRAIN" }
	RasterizerState = RasterizerState_two_sided
}
Effect atlas_political_fix_two_sidedShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "TERRAIN" }
	RasterizerState = ShadowRasterizerState_two_sided
}

Effect atlas_political_fix_city_gradient_two_sided
{
	VertexShader = "VS_hz_city"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "ATLAS" "ENABLE_SNOW" "GRADIENT_BORDERS" "TERRAIN" "CITY_GRADIENT" }
	RasterizerState = RasterizerState_two_sided
}
Effect atlas_political_fix_city_gradient_two_sidedShadow
{
	VertexShader = "VS_hz_city_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "TERRAIN" }
	RasterizerState = ShadowRasterizerState_two_sided
}


###############################################
# PAPERMAP (SHOW_IN_PAPERMAP)
###############################################

Effect standard_papermap_only
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "FLATLIGHT" "SHOW_IN_PAPERMAP" "NOT_SHOW_WITHOUT_PAPERMAP" "TERRAIN" }
}
Effect standard_papermap_onlyShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "FLATLIGHT" "SHOW_IN_PAPERMAP" "NOT_SHOW_WITHOUT_PAPERMAP" "TERRAIN" }
	RasterizerState = ShadowRasterizerState
}

Effect standard_papermap_only_map_table
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "FLATLIGHT" "SHOW_IN_PAPERMAP" "MAP_TABLE" "TERRAIN" }
}

Effect standard_show_in_papermap
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "SHOW_IN_PAPERMAP" "TERRAIN"
		"RIM_INTENSITY_FACTOR 20"
	}
	BlendStates = { "BlendState" "GBufferBlendState" "GBufferBlendState" "GBufferBlendState" }
}
Effect standard_show_in_papermapShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "SHOW_IN_PAPERMAP" "TERRAIN" }
	RasterizerState = ShadowRasterizerState
}

Effect ship_hull_show_in_papermap
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "SHIP" "HULL" "UNIQUE_UV_SET" "SHOW_IN_PAPERMAP" "TERRAIN"
		"LIGHT_INTENSITY_FACTOR 0.1"
		"CUBEMAP_INTENSITY_FACTOR 8"
		"ROUGHTNESS_FACTOR 0.5"
		"RIM_INTENSITY_FACTOR 20"
	}
	BlendStates = { "BlendState" "GBufferBlendState" "GBufferBlendState" "GBufferBlendState" }
}
Effect ship_hull_show_in_papermapShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "SHIP" "HULL" "UNIQUE_UV_SET" "SHOW_IN_PAPERMAP" "TERRAIN" }
	RasterizerState = ShadowRasterizerState
}

Effect ship_hull_show_in_papermap_two_sided
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "SHIP" "HULL" "UNIQUE_UV_SET" "SHOW_IN_PAPERMAP" "TERRAIN"
		"LIGHT_INTENSITY_FACTOR 0.1"
		"CUBEMAP_INTENSITY_FACTOR 8"
		"ROUGHTNESS_FACTOR 0.5"
		"RIM_INTENSITY_FACTOR 20"
	}
	RasterizerState = ShadowRasterizerState_two_sided
}
Effect ship_hull_show_in_papermap_two_sidedShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "SHIP" "HULL" "UNIQUE_UV_SET" "SHOW_IN_PAPERMAP" "TERRAIN" }
}

Effect ship_flag_show_in_papermap
{
	VertexShader = "VS_sine_animation"
	PixelShader = "PS_standard"
	Defines = { "SHIP" "FLAG" "UNIT_BUFFERS" "SHOW_IN_PAPERMAP" "TERRAIN"
		"LIGHT_INTENSITY_FACTOR 0.1"
		"CUBEMAP_INTENSITY_FACTOR 1"
		"ROUGHTNESS_FACTOR 0.5" 
		"RIM_INTENSITY_FACTOR 5"}
	
	BlendStates = { "BlendState" "GBufferBlendState" "GBufferBlendState" "GBufferBlendState" }
}
Effect ship_flag_show_in_papermapShadow
{
	VertexShader = "VS_sine_animation_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "SHIP" "FLAG" "UNIT_BUFFERS" "SHOW_IN_PAPERMAP" "TERRAIN" }
	RasterizerState = ShadowRasterizerState
}

Effect ship_flag_show_in_papermap_two_sided
{
	VertexShader = "VS_sine_animation"
	PixelShader = "PS_standard"
	Defines = { "SHIP" "FLAG" "UNIT_BUFFERS" "SHOW_IN_PAPERMAP" "TERRAIN"
		"LIGHT_INTENSITY_FACTOR 0.1"
		"CUBEMAP_INTENSITY_FACTOR 1"
		"ROUGHTNESS_FACTOR 0.5" 
		"RIM_INTENSITY_FACTOR 5"}
	RasterizerState = RasterizerState_two_sided
}
Effect ship_flag_show_in_papermap_two_sidedShadow
{
	VertexShader = "VS_sine_animation_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "SHIP" "FLAG" "UNIT_BUFFERS" "SHOW_IN_PAPERMAP" "TERRAIN" }
	RasterizerState = ShadowRasterizerState_two_sided
}

Effect ship_pennant_show_in_papermap
{
	VertexShader = "VS_sine_animation"
	PixelShader = "PS_standard"
	Defines = { "SHIP" "FLAG" "PENNANT" "UNIT_BUFFERS" "SHOW_IN_PAPERMAP" "TERRAIN"
		"LIGHT_INTENSITY_FACTOR 0.1"
		"CUBEMAP_INTENSITY_FACTOR 8"
		"ROUGHTNESS_FACTOR 0.5"
		"RIM_INTENSITY_FACTOR 20"
	}
	BlendStates = { "BlendState" "GBufferBlendState" "GBufferBlendState" "GBufferBlendState" }
}
Effect ship_pennant_show_in_papermapShadow
{
	VertexShader = "VS_sine_animation_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "SHIP" "FLAG" "PENNANT" "UNIT_BUFFERS" "SHOW_IN_PAPERMAP" "TERRAIN" }
	RasterizerState = ShadowRasterizerState
}

Effect ship_pennant_show_in_papermap_two_sided
{
	VertexShader = "VS_sine_animation"
	PixelShader = "PS_standard"
	Defines = { "SHIP" "FLAG" "PENNANT" "UNIT_BUFFERS" "SHOW_IN_PAPERMAP" "TERRAIN"
		"LIGHT_INTENSITY_FACTOR 0.1"
		"CUBEMAP_INTENSITY_FACTOR 8"
		"ROUGHTNESS_FACTOR 0.5"
		"RIM_INTENSITY_FACTOR 20"
	}
	RasterizerState = RasterizerState_two_sided
}
Effect ship_pennant_show_in_papermap_two_sidedShadow
{
	VertexShader = "VS_sine_animation_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "SHIP" "FLAG" "PENNANT" "UNIT_BUFFERS" "SHOW_IN_PAPERMAP" "TERRAIN" }
	RasterizerState = ShadowRasterizerState_two_sided
}

Effect ship_sail_show_in_papermap
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "SHIP" "SAIL" "UNIT_BUFFERS" "SHOW_IN_PAPERMAP" "TERRAIN"
		"LIGHT_INTENSITY_FACTOR 0.1"
		"CUBEMAP_INTENSITY_FACTOR 8"
		"ROUGHTNESS_FACTOR 0.5"
		"RIM_INTENSITY_FACTOR 20"
	}
	BlendStates = { "BlendState" "GBufferBlendState" "GBufferBlendState" "GBufferBlendState" }
}
Effect ship_sail_show_in_papermapShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "SHIP" "SAIL" "UNIT_BUFFERS" "SHOW_IN_PAPERMAP" "TERRAIN" }
	RasterizerState = ShadowRasterizerState
}

Effect ship_sail_show_in_papermap_two_sided
{
	VertexShader = "VS_standard"
	PixelShader = "PS_standard"
	Defines = { "SHIP" "SAIL" "UNIT_BUFFERS" "SHOW_IN_PAPERMAP" "TERRAIN"
		"LIGHT_INTENSITY_FACTOR 0.1"
		"CUBEMAP_INTENSITY_FACTOR 8"
		"ROUGHTNESS_FACTOR 0.5"
		"RIM_INTENSITY_FACTOR 20"
	}
	RasterizerState = RasterizerState_two_sided
}
Effect ship_sail_show_in_papermap_two_sidedShadow
{
	VertexShader = "VS_standard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "SHIP" "SAIL" "UNIT_BUFFERS" "SHOW_IN_PAPERMAP" "TERRAIN" }
	RasterizerState = ShadowRasterizerState_two_sided
}


###############################################
# CITY GRID
###############################################

Effect city_grid_mesh_atlas
{
	VertexShader = "VS_hz_city"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "ATLAS" "PDX_MESH_SNAP_VERTICES_TO_TERRAIN_CLAMPED" "ENABLE_SNOW" "GRADIENT_BORDERS" "TERRAIN" "CITY_GRID_SQUISH" }
}
Effect city_grid_mesh_atlasShadow
{
	VertexShader = "VS_hz_city_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "PDX_MESH_SNAP_VERTICES_TO_TERRAIN_CLAMPED" "TERRAIN" "CITY_GRID_SQUISH" "PDX_MESH_BLENDSHAPES" }
	RasterizerState = ShadowRasterizerState
}

Effect city_grid_mesh_two_sided
{
	VertexShader = "VS_hz_city"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "ATLAS" "PDX_MESH_SNAP_VERTICES_TO_TERRAIN_CLAMPED" "ENABLE_SNOW" "GRADIENT_BORDERS" "TERRAIN" "CITY_GRID_SQUISH" }
	RasterizerState = RasterizerState_two_sided
}
Effect city_grid_mesh_two_sidedShadow
{
	VertexShader = "VS_hz_city_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "PDX_MESH_SNAP_VERTICES_TO_TERRAIN_CLAMPED" "TERRAIN" "CITY_GRID_SQUISH" "PDX_MESH_BLENDSHAPES" }
	RasterizerState = ShadowRasterizerState_two_sided
}


###############################################
# TERRAIN SHADER
###############################################
Effect terrain_chameleon
{
	VertexShader = "VS_terrain_chameleon"
	PixelShader = "PS_terrain_chameleon"
	DepthStencilState = ChameleonStencilState
	Defines = {"ENABLE_SNOW" "GRADIENT_BORDERS" "TERRAIN" "TERRAIN_COLOR_OVERLAY" "SHADOWS_ENABLED"}
}

#Effect terrain_chameleonShadow we dont want the chamelon shaders to create a shadow
#{
#	VertexShader = "VS_standard_shadow"
#	PixelShader = "PixelPdxMeshStandardShadow"
#	RasterizerState = ShadowRasterizerState
#	Defines = {"TERRAIN"}
#}

Effect terrain_chameleon_mapobject
{
	VertexShader = "VS_terrain_chameleon_mapobject"
	PixelShader = "PS_terrain_chameleon"
	DepthStencilState = ChameleonStencilState
	Defines = {"ENABLE_SNOW" "GRADIENT_BORDERS" "TERRAIN" "TERRAIN_COLOR_OVERLAY" "SHADOWS_ENABLED"}
}

#Effect terrain_chameleonShadow_mapobject
#{
#	VertexShader = "VS_mapobject_shadow"
#	PixelShader = "PS_jomini_mapobject_shadow"
#	RasterizerState = ShadowRasterizerState
#	Defines = {"TERRAIN"}
#}
Effect hz436_weir
{
	VertexShader = "VS_hz_alt_weir"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "TERRAIN" "GRADIENT_BORDERS" "TERRAIN" "CITY_GRADIENT" }
}

Effect hz436_weir_mapobject
{
	VertexShader = "VS_hz_weir"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "GRADIENT_BORDERS" "TERRAIN" }
}

Effect hz436_weirShadow
{
	VertexShader = "VS_hz_alt_weir_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "TERRAIN" }
}

Effect hz436_weirShadow_mapobject
{
	VertexShader = "VS_hz_weir_shadow"
	PixelShader = "PS_jomini_mapobject_shadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "TERRAIN" }
}

Effect hz436_yard
{
	VertexShader = "VS_hz_alt_yard"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "TERRAIN" "GRADIENT_BORDERS" "TERRAIN" "CITY_GRADIENT" }
}

Effect hz436_yard_mapobject
{
	VertexShader = "VS_hz_yard"
	PixelShader = "PS_standard"
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "GRADIENT_BORDERS" "TERRAIN" }
}

Effect hz436_yardShadow
{
	VertexShader = "VS_hz_alt_yard_shadow"
	PixelShader = "PixelPdxMeshStandardShadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "TERRAIN" }
}

Effect hz436_yardShadow_mapobject
{
	VertexShader = "VS_hz_yard_shadow"
	PixelShader = "PS_jomini_mapobject_shadow"
	RasterizerState = ShadowRasterizerState
	Defines = { "ENABLE_GAME_CONSTANTS" "ENABLE_TERRAIN"  "TERRAIN" }
}
