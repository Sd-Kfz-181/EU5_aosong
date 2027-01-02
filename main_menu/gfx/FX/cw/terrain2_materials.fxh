Includes = {
	"cw/upscale_utils.fxh"
	"cw/terrain2_math.fxh"
	"cw/terrain2_heightmap.fxh"
	"cw/terrain2_utils.fxh"
	"cw/terrain2_biomes.fxh"
	"cw/put_string_util.fxh"
	"cw/terrain2_virtual_layer_materials.fxh"
	"cw/terrain2_virtual_layer_curvature.fxh"
}

BindlessResources
{
	Texture
}

Sampler PointSampler
{
	MagFilter = "Point"
	MinFilter = "Point"
	MipFilter = "Point"
	SampleModeU = "Clamp"
	SampleModeV = "Clamp"
}

Sampler DetailMaskPointSampler
{
	MagFilter = "Point"
	MinFilter = "Point"
	MipFilter = "Point"
	SampleModeU = "Clamp"
	SampleModeV = "Clamp"
}

Sampler BiomeMaterialSampler
{
	MagFilter = "Linear"
	MinFilter = "Linear"
	MipFilter = "Linear"
	SampleModeU = "Wrap"
	SampleModeV = "Wrap"
}

# Colormap. Not accounted for in terrain2, but used in eg. meshes.
# TODO[TS]: Move out of terrain2 folder?
TextureSampler ColorTexture
{
	Ref = PdxTerrainColorMap
	MagFilter = "Linear"
	MinFilter = "Linear"
	MipFilter = "Linear"
	SampleModeU = "Wrap"
	SampleModeV = "Clamp"
}
struct STerrain2MaterialHandles
{
	int _DiffuseHandle;
	int _NormalHandle;
	int _PropertiesHandle;
	int _Pad0;
}

struct STerrain2Biome
{
	# NOTE[TS]: HLSL packs array elements to 16 bytes. So in C++ this is declared as int32[64]
	int4 _Materials[16];
}

struct SBiomeMaterialConstants
{
	STerrain2MaterialHandles _MaterialHandles[256];
	STerrain2Biome _Biomes[200];
}

ConstantBuffer( PdxTerrain2MaterialConstants )
{
	float _InvMaterialTileSize;
	float _TriPlanarUVTightenFactor;
	int _NumMaterials;
	int _NumBiomes;
	SBiomeMaterialConstants _BiomeMaterialConstants;
}

Code
[[
	STerrain2MaterialHandles GetMaterialHandles( int BiomeIdx, int MaterialIdx )
	{
		// Aosong stage-only raw decal markers refer to the explicitly defined GLOBAL
		// material handles, not the 16 ordinary per-biome texture entries.
		if (MaterialIdx >= 71 && MaterialIdx <= 74 && MaterialIdx < _NumMaterials)
		{
			return _BiomeMaterialConstants._MaterialHandles[ MaterialIdx ];
		}
		int MaterialIdx1 = MaterialIdx / 4;
		int MaterialIdx2 = MaterialIdx % 4;
		ASSERT_FORMAT( BiomeIdx >= 0 && BiomeIdx < _NumBiomes, "BiomeIdx out of range, NumBiomes '%d', got index '%d'", _NumBiomes, BiomeIdx );
		int MaterialHandleIdx = _BiomeMaterialConstants._Biomes[ BiomeIdx ]._Materials[ MaterialIdx1 ][ MaterialIdx2 ];
		ASSERT_FORMAT( MaterialHandleIdx >= 0 && MaterialHandleIdx < _NumMaterials, "MaterialHandleIdx out of range, NumMaterials '%d', got index '%d'", _NumMaterials, MaterialHandleIdx );
		return _BiomeMaterialConstants._MaterialHandles[ MaterialHandleIdx ];
	}

	float4 CalcHeightBlendFactors( float4 MaterialHeights, float4 MaterialFactors, float BlendRange )
	{
		float4 Mat = MaterialHeights + MaterialFactors;
		float BlendStart = max( max( Mat.x, Mat.y ), max( Mat.z, Mat.w ) ) - BlendRange;

		float4 MatBlend = max( Mat - vec4( BlendStart ), vec4( 0.0 ) );

		float Epsilon = 0.00001;
		return float4( MatBlend ) / ( dot( MatBlend, vec4( 1.0 ) ) + Epsilon );
	}

	int ExtractMaterialIndex( uint MaterialMask )
	{
		// For now the mask is just the index, clamp it to 15 which is currently seeing hardcoded dependencies in game projects
		// (technically it should support up to 63 (as per STerrain2Biome) or even 255 if we limit the amount of biomes (so we can fit the data in a constantbuffer))
		// Keep the native local-slot limit for all ordinary values.
		if (MaterialMask >= 71u && MaterialMask <= 74u && MaterialMask < uint(_NumMaterials))
			return int(MaterialMask);
		return min( MaterialMask, 15 );
	}

	void SampleMaterialTextures( float2 MaterialUV, int BiomeIdx, int MaterialIdx, out float4 DiffuseAndHeight, out float3 Normal, out float4 Properties )
	{
		STerrain2MaterialHandles Handles = GetMaterialHandles( BiomeIdx, MaterialIdx );

		Texture2D MaterialDiffuse = GetBindlessTexture2DNonUniform( Handles._DiffuseHandle );
		Texture2D MaterialNormal = GetBindlessTexture2DNonUniform( Handles._NormalHandle );
		Texture2D MaterialProperties = GetBindlessTexture2DNonUniform( Handles._PropertiesHandle );

		DiffuseAndHeight = PdxSampleTex2DUpscale( MaterialDiffuse, BiomeMaterialSampler, MaterialUV );
		Normal = UnpackRRxGNormal( PdxSampleTex2DUpscale( MaterialNormal, BiomeMaterialSampler, MaterialUV ) );
		Properties = PdxSampleTex2DUpscale( MaterialProperties, BiomeMaterialSampler, MaterialUV );
	}

	uint GetMaterialMaskAt( uint2 PhysicalTexel )
	{
		return PdxTexture2DLoad0( VirtualMaterialsPhysicalTexture, PhysicalTexel ).r;
	}

	int GetTopMaterialIndexAt( uint2 PhysicalTexel )
	{
		uint Mask = GetMaterialMaskAt( PhysicalTexel );
		return ExtractMaterialIndex( Mask );
	}

	template < typename T >
	T LerpBilinear( float2 Frac, T TL, T TR, T BL, T BR )
	{
		T L1 = lerp( TL, TR, Frac.x );
		T L2 = lerp( BL, BR, Frac.x );
		return lerp( L1, L2, Frac.y );
	}

	float3 GetTriPlanarUVBlendFactor( float3 Normal )
	{
		const float3 Tighten = float3( _TriPlanarUVTightenFactor, _TriPlanarUVTightenFactor, _TriPlanarUVTightenFactor );

		Normal = abs( Normal );

		if( Normal.y < 0.866 )
		{
			Normal.y = 0.0f;
		}

		float3 Blending = Normal - Tighten;

		// Force weights to sum to 1.0
		Blending = normalize( max( Blending, 0.00001 ) );
		float B = ( Blending.x + Blending.y + Blending.z );
		Blending /= float3( B, B, B );
		return Blending;
	}

	void SampleMaterials( SPhysicalTexel MaterialsTexel, float2 MaterialUV, int4 Biome, int4 MaterialIndex, out float4 DiffuseAndHeightOut, out float3 NormalOut, out float4 PropertiesOut )
	{
		float4 Diffuses[ 4 ];
		float3 Normals[ 4 ];
		float4 Properties[ 4 ];
		for ( int i = 0; i < 4; ++i )
		{
			SampleMaterialTextures( MaterialUV, Biome[ i ], MaterialIndex[ i ], Diffuses[ i ], Normals[ i ], Properties[ i ] );
		}

		DiffuseAndHeightOut = LerpBilinear( MaterialsTexel._PositionFrac, Diffuses[ 0 ], Diffuses[ 1 ], Diffuses[ 2 ], Diffuses[ 3 ] );
		NormalOut = LerpBilinear( MaterialsTexel._PositionFrac, Normals[ 0 ], Normals[ 1 ], Normals[ 2 ], Normals[ 3 ] );
		PropertiesOut = LerpBilinear( MaterialsTexel._PositionFrac, Properties[ 0 ], Properties[ 1 ], Properties[ 2 ], Properties[ 3 ] );
	}

	void BlendTriPlanarMaterials( float4 DiffuseAndHeight, float3 Normal, float4 Properties, float BlendFactor,
								  inout float4 DiffuseAndHeightInOut, inout float3 NormalInOut, inout float4 PropertiesInOut )
	{
		DiffuseAndHeightInOut += DiffuseAndHeight * BlendFactor;
		NormalInOut += Normal * BlendFactor;
		PropertiesInOut += Properties * BlendFactor;
	}

	struct SCalculateMaterialsInput
	{
		static SCalculateMaterialsInput Init( float3 WorldSpacePosition, float3 WorldSpaceNormal )
		{
			SCalculateMaterialsInput Out;
			Out._WorldSpacePosition = WorldSpacePosition;
			Out._WorldSpaceNormal = WorldSpaceNormal;
			Out._WorldSpacePositionNoise = vec2( 0 );
			Out._DetailNormalFactor = 1.0;
			return Out;
		}

		float3 _WorldSpacePosition;
		float3 _WorldSpaceNormal;
		float2 _WorldSpacePositionNoise; // Optional noise to add to world space position before sampling materials. 0.0 means no noise
		float _DetailNormalFactor; // 1.0 means default strength detail normals, 0.0 means no detail normal at all
	};

	struct SCalculateMaterialsOutput
	{
		static SCalculateMaterialsOutput Init()
		{
			SCalculateMaterialsOutput Out;
			Out._DetailDiffuseAndHeight = vec4( 0 );
			Out._DetailNormal = vec3( 0 );
			Out._DetailProperties = vec4( 0 );
			Out._BlendWeights = vec3( 0 );
			Out._WorldSpaceNormal = vec3( 0 );
			return Out;
		}

		float4 _DetailDiffuseAndHeight;
		// Note that this has limited usefulness outside of CalculateMaterialsAndNormal, it will contain the sampled normal maps
		// See calculation of SCalculateMaterialsOutput::_WorldSpaceNormal for details about why it cannot really be used as is
		float3 _DetailNormal;
		float4 _DetailProperties;
		float3 _BlendWeights;
		float3 _WorldSpaceNormal;
	};


	// Note NormalOut is more or less only useful for debugging purposes
	void SampleMaterialsTriPlanar( SCalculateMaterialsInput Input, int4 MaterialIndex, int4 Biome, SPhysicalTexel MaterialsTexel, float3 BlendFactor,
								   out float4 DiffuseAndHeightOut, out float3 NormalOut, out float4 PropertiesOut, out float3 WorldSpaceNormalOut )
	{
		DiffuseAndHeightOut = vec4( 0 );
		NormalOut = vec3( 0 );
		PropertiesOut = vec4( 0 );
		WorldSpaceNormalOut = vec3( 0 );

		float3 WorldSpacePosition = Input._WorldSpacePosition;
		float3 WorldSpaceNormal = Input._WorldSpaceNormal;

		float4 DiffuseAndHeight;
		float3 Normal;
		float4 Properties;
		float Epsilon = 0.01;
		if( BlendFactor[ 0 ] > Epsilon )
		{
			// See this post for details about all the flipping: https://bgolus.medium.com/normal-mapping-for-a-triplanar-shader-10bf39dca05a
			float SignX = WorldSpaceNormal.x < 0.0 ? -1.0 : 1.0;
			float2 MaterialUV = WorldSpacePosition.zy * _InvMaterialTileSize * float2( SignX, -1 );
			SampleMaterials( MaterialsTexel, MaterialUV, Biome, MaterialIndex, DiffuseAndHeight, Normal, Properties );
			BlendTriPlanarMaterials( DiffuseAndHeight, Normal, Properties, BlendFactor[0], DiffuseAndHeightOut, NormalOut, PropertiesOut );

			Normal.xy *= Input._DetailNormalFactor;
			Normal.x *= SignX; // Account for flipped uv
			Normal.y *= -1.0;
			float3 ReorientedNormal = ReorientNormal( float3( WorldSpaceNormal.zy, abs( WorldSpaceNormal.x ) ), Normal );
			ReorientedNormal.z *= SignX;
			WorldSpaceNormalOut += ReorientedNormal.zyx * BlendFactor[ 0 ];
		}

		if( BlendFactor[ 1 ] > Epsilon )
		{
			float2 MaterialUV = WorldSpacePosition.xz * _InvMaterialTileSize * float2( 1, -1 );
			SampleMaterials( MaterialsTexel, MaterialUV, Biome, MaterialIndex, DiffuseAndHeight, Normal, Properties );
			BlendTriPlanarMaterials( DiffuseAndHeight, Normal, Properties, BlendFactor[1], DiffuseAndHeightOut, NormalOut, PropertiesOut );

			Normal.xy *= Input._DetailNormalFactor;
			Normal.y *= -1.0;
			float3 ReorientedNormal = ReorientNormal( WorldSpaceNormal.xzy, Normal );
			WorldSpaceNormalOut += ReorientedNormal.xzy * BlendFactor[ 1 ];
		}

		if( BlendFactor[ 2 ] > Epsilon )
		{
			float SignZ = WorldSpaceNormal.z < 0.0 ? -1.0 : 1.0;
			float2 MaterialUV = WorldSpacePosition.xy * _InvMaterialTileSize * float2( -SignZ, -1 );
			SampleMaterials( MaterialsTexel, MaterialUV, Biome, MaterialIndex, DiffuseAndHeight, Normal, Properties );
			BlendTriPlanarMaterials( DiffuseAndHeight, Normal, Properties, BlendFactor[2], DiffuseAndHeightOut, NormalOut, PropertiesOut );

			Normal.xy *= Input._DetailNormalFactor;
			Normal.x *= -SignZ; // Account for flipped uv
			Normal.y *= -1.0;
			float3 ReorientedNormal = ReorientNormal( float3( WorldSpaceNormal.xy, abs( WorldSpaceNormal.z ) ), Normal );
			ReorientedNormal.z *= SignZ;
			WorldSpaceNormalOut += ReorientedNormal.xyz * BlendFactor[ 2 ];
		}
	}

	SCalculateMaterialsOutput CalculateMaterialsAndNormal( SCalculateMaterialsInput Input )
	{
		SCalculateMaterialsOutput Out = SCalculateMaterialsOutput::Init();

		float3 WorldSpacePosition = Input._WorldSpacePosition;
		SPhysicalTexel MaterialsTexel = CalculateVirtualLayersPhysicalTexel( WorldSpacePosition );

		float2 MaterialToWorld = _TerrainSize * _VirtualLayersClipmapConstants._InvVirtualTextureSize;
		float2 MaterialTexelSizeInWorldSpace = MaterialToWorld * float( 1u << MaterialsTexel._PageMip );
		float2 WorldSpace00 = WorldSpacePosition.xz - MaterialTexelSizeInWorldSpace * MaterialsTexel._PositionFrac;

		int2 Offsets[ 4 ] = { int2( 0, 0 ), int2( 1, 0 ), int2( 0, 1 ), int2( 1, 1 ) };
		int4 MaterialIndex;
		int4 Biome;
		for ( int i = 0; i < 4; ++i )
		{
			MaterialIndex[ i ] = GetTopMaterialIndexAt( MaterialsTexel._Position + Offsets[ i ] );
			Biome[ i ] = GetBiomeWorldspace( WorldSpace00 + MaterialTexelSizeInWorldSpace * Offsets[ i ], MaterialIndex[ i ] );
		}

#ifdef TRIPLANAR_UV_MAPPING_ENABLED
		float3 BlendFactor = GetTriPlanarUVBlendFactor( Input._WorldSpaceNormal );
		SampleMaterialsTriPlanar( Input, MaterialIndex, Biome, MaterialsTexel, BlendFactor, Out._DetailDiffuseAndHeight, Out._DetailNormal, Out._DetailProperties, Out._WorldSpaceNormal );

		// For material debugging only
		Out._BlendWeights = BlendFactor;
#else
		float2 MaterialUV = WorldSpacePosition.xz * _InvMaterialTileSize * float2( 1, -1 );
		SampleMaterials( MaterialsTexel, MaterialUV, Biome, MaterialIndex, Out._DetailDiffuseAndHeight, Out._DetailNormal, Out._DetailProperties );

		float3 Normal = Out._DetailNormal;
		Normal.xy *= Input._DetailNormalFactor;
		Normal.y *= -1.0;
		Out._WorldSpaceNormal = ReorientNormal( Input._WorldSpaceNormal.xzy, Normal ).xzy;

		// For material debugging only
		Out._BlendWeights = float3( 0, 1, 0 );
#endif

		return Out;
	}

#ifdef TERRAIN2_CURVATURE_ENABLED
	float CalculateCurvature( float3 WorldSpacePosition )
	{
		return SampleCurvature( WorldSpacePosition );
	}
#endif // TERRAIN2_CURVATURE_ENABLED
]]
