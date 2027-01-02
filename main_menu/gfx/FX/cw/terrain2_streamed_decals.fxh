Includes = {
	"cw/terrain2_math.fxh"
}

struct SDecalBufferData
{
	float2x2 _HeightmapToDecalSpace;
	float2 _DecalPosition;

	int _TextureIdx;
	int _DecalMipOffset;
	float _Strength;
	
	float _GroundLevel;
	float _FadeMargin;
	int _HeightBlendMode : 8;
	int _MaterialBlendMode : 8;
	int _CurvatureBlendMode : 8;
	int _Padding : 8;
	float _CurvatureStrength;
};

StructuredBufferTexture DecalBuffer
{
	Ref = PdxDecalBuffer
	Type = SDecalBufferData
}

BufferTexture DecalIndexBuffer
{
	Ref = PdxDecalIndexBuffer
	type = uint
}

BufferTexture DecalOffsetBuffer
{
	Ref = PdxDecalOffsetBuffer
	type = uint
}

ConstantBuffer( PdxTerrain2DecalConstants )
{
	int2 _GridCellSize;
	int2 _GridCellCount;
	float _Padding;
}

Code
[[
	float2 CalcDecalSpacePosition( float2 HeightmapPosition, SDecalBufferData Decal )
	{
		// +0.5 to convert from -0.5->0.5 to 0->1
		return mul( Decal._HeightmapToDecalSpace, HeightmapPosition - Decal._DecalPosition ) + vec2( 0.5 );
	}

	bool IntersectsDecal( float2 DecalSpacePosition )
	{
		return ( DecalSpacePosition.x >= 0.0 ) && ( DecalSpacePosition.x < 1.0 ) && ( DecalSpacePosition.y >= 0.0 ) && ( DecalSpacePosition.y < 1.0 );
	}

	enum class EDecalHeightBlendMode : int
	{
		Add = 0,
		Subtract,
		Multiply,
		Min,
		Max,
		Override,
	};

	enum class EDecalMaterialBlendMode : int
	{
		Min = 0,
		Max,
		Override,
		HeightMax,
		HeightMin,
	};

	enum class EDecalCurvatureBlendMode : int
	{
		AddSub = 0,
		HeightMax,
		HeightMin,
	};

	struct SDecalBlendData
	{
		float _FadeFactor;
	
		float _BaseHeight;
		float _DecalHeight;
		bool _HasDecalHeight;
		
		uint _BaseMaterial;
		uint _DecalMaterial;
		bool _HasDecalMaterial;
		
#if defined( TERRAIN2_CURVATURE_ENABLED )
		float _BaseCurvature;
		float _DecalCurvature;
		bool _HasDecalCurvature;
#endif
	};

	uint2 GetGridCellDecalRange( int2 HeightmapPos )
	{
		uint IndexX = clamp( HeightmapPos.x / _GridCellSize.x, 0, _GridCellCount.x - 1 );
		uint IndexY = clamp( HeightmapPos.y / _GridCellSize.y, 0, _GridCellCount.y - 1 );
		uint Pos = IndexX * _GridCellCount.y + IndexY;
		uint DecalIndexStart = Pos > 0 ? PdxReadBuffer( DecalOffsetBuffer, Pos - 1 ) : 0;
		uint DecalIndexEnd = PdxReadBuffer( DecalOffsetBuffer, Pos );
		return uint2( DecalIndexStart, DecalIndexEnd );
	}

	// FadeMargin is a normalized float describing how far into the
	// decal we fade the height value. FadeMargin == 0 = no fade
	// (fade ends at border of the decal), 1 = fade is applied to whole decal.
	float CalcFadeFactor( float2 Uv, float FadeMargin )
	{
		if ( FadeMargin == 0.0f )
		{
			return 1.0f;
		}

		// Scale + translate the UV such that the origin is at the <.5, .5> point of the decal
		float2 Uv2 = Uv * 2.0f - 1.0f;

		// Find the distance from the current UV coordinates to the closest edge of the rounded rectangle.
		// See "Rounded Box" formula in https://iquilezles.org/articles/distfunctions2d/
		float2 UvAbs = abs( Uv2 ); // Fold into positive quadrant
		float2 FadeMarginPoint = ( float2( 1, 1 ) - FadeMargin );
		float2 ToUvAbs = UvAbs - FadeMarginPoint;
		float2 NegativeClamped = max( ToUvAbs, 0.0f );
		float DistFromFadeEdge = length( NegativeClamped );

		return smoothstep( 0.0f, FadeMargin, FadeMargin - DistFromFadeEdge );
	}

	// Transforms local decal height value into a global heightmap space
	float TransformDecalHeight( float DecalHeight, float HeightScale, float LocalOffset, float GlobalOffset )
	{
		DecalHeight = saturate( DecalHeight + LocalOffset );
		DecalHeight *= HeightScale;
		DecalHeight = saturate( DecalHeight + GlobalOffset );

		return DecalHeight;
	}
	
	float GetTransformedDecalHeight( float DecalHeight, EDecalHeightBlendMode HeightBlendMode, float GroundLevel, float Strength )
	{
		switch ( HeightBlendMode )
		{
			case EDecalHeightBlendMode::Add:
			{
				// With "Add" and "Subtract" blend modes GroundLevel value is interpreted as a negative height offset in local decal space
				const float LocalOffset = -GroundLevel;
				return TransformDecalHeight( DecalHeight, Strength, LocalOffset, 0.0f );
			}
			case EDecalHeightBlendMode::Subtract:
			{
				const float LocalOffset = -GroundLevel;
				return TransformDecalHeight( DecalHeight, Strength, LocalOffset, 0.0f );
			}
			case EDecalHeightBlendMode::Multiply:
			{
				// With "Multiply" and "Min" blend modes GroundLevel value is interpreted as the global height offset
				// from the top of the heightmap (1.0f) to the top of the transformed decal.
				// Note that GlobalOffset represents an offset of the bottom of the transformed decal from the bottom of the heightmap (0.0f)
				// therefore we also need to subtract the full decal height scale (Strength).
				const float GlobalOffset = 1.0f - GroundLevel - Strength;
				return TransformDecalHeight( DecalHeight, Strength, 0.0f, GlobalOffset );
			}
			case EDecalHeightBlendMode::Min:
			{
				const float GlobalOffset = 1.0f - GroundLevel - Strength;
				return TransformDecalHeight( DecalHeight, Strength, 0.0f, GlobalOffset );
			}
			case EDecalHeightBlendMode::Max:
			{
				// With "Max" and "Override" blend modes GroundLevel is interpreted as an offset
				// of the bottom of the transformed decal from the bottom of the heightmap (0.0f).
				const float GlobalOffset = GroundLevel;
				return TransformDecalHeight( DecalHeight, Strength, 0.0f, GlobalOffset );
			}
			case EDecalHeightBlendMode::Override:
			{
				const float GlobalOffset = GroundLevel;
				return TransformDecalHeight( DecalHeight, Strength, 0.0f, GlobalOffset );
			}
			default:
				return 0.0f;
		}
	}

	float BlendDecalHeights( SDecalBufferData Decal, SDecalBlendData DecalBlendData )
	{
		EDecalHeightBlendMode HeightBlendMode = (EDecalHeightBlendMode)Decal._HeightBlendMode;
		const float TransformedDecalHeight = GetTransformedDecalHeight( DecalBlendData._DecalHeight, HeightBlendMode, Decal._GroundLevel, Decal._Strength );
		
		switch ( HeightBlendMode )
		{
			case EDecalHeightBlendMode::Add:
			{
				return saturate( DecalBlendData._BaseHeight + TransformedDecalHeight );
			}
			case EDecalHeightBlendMode::Subtract:
			{
				return saturate( DecalBlendData._BaseHeight - TransformedDecalHeight );
			}
			case EDecalHeightBlendMode::Multiply:
			{
				return DecalBlendData._BaseHeight * TransformedDecalHeight;
			}
			case EDecalHeightBlendMode::Min:
			{
				return min( DecalBlendData._BaseHeight, TransformedDecalHeight );
			}
			case EDecalHeightBlendMode::Max:
			{
				return max( DecalBlendData._BaseHeight, TransformedDecalHeight );
			}
			case EDecalHeightBlendMode::Override:
			{
				return TransformedDecalHeight;
			}
			
			default:
				return DecalBlendData._BaseHeight;
		}
	}

	uint BlendDecalMaterial( SDecalBufferData Decal, SDecalBlendData DecalBlendData )
	{

		switch ( (EDecalMaterialBlendMode)Decal._MaterialBlendMode )
		{
			case EDecalMaterialBlendMode::Min:
			{
				// Scope exactly to the already-native MIN case, avoiding shader enum casts.
				// The explicit staged marker overrides; 255 remains non-writing.
				if (DecalBlendData._DecalMaterial >= 71u && DecalBlendData._DecalMaterial <= 74u)
				{
					return DecalBlendData._DecalMaterial;
				}
				return min( DecalBlendData._BaseMaterial, DecalBlendData._DecalMaterial );
			}
			case EDecalMaterialBlendMode::Max:
			{
				return max( DecalBlendData._BaseMaterial, DecalBlendData._DecalMaterial );
			}
			case EDecalMaterialBlendMode::Override:
			{
				return DecalBlendData._DecalMaterial;
			}
			case EDecalMaterialBlendMode::HeightMax:
			{
				const float TransformedDecalHeight = GetTransformedDecalHeight( DecalBlendData._DecalHeight, EDecalHeightBlendMode::Max, Decal._GroundLevel, Decal._Strength );
				return ( TransformedDecalHeight > DecalBlendData._BaseHeight ) ? DecalBlendData._DecalMaterial : DecalBlendData._BaseMaterial;
			}
			case EDecalMaterialBlendMode::HeightMin:
			{
				const float TransformedDecalHeight = GetTransformedDecalHeight( DecalBlendData._DecalHeight, EDecalHeightBlendMode::Min, Decal._GroundLevel, Decal._Strength );
				return ( TransformedDecalHeight < DecalBlendData._BaseHeight ) ? DecalBlendData._DecalMaterial : DecalBlendData._BaseMaterial;
			}
			
			default:
				return DecalBlendData._BaseMaterial;
		}
	}

#if defined( TERRAIN2_CURVATURE_ENABLED )
	float BlendDecalCurvature( SDecalBufferData Decal, SDecalBlendData DecalBlendData )
	{
		// Decal curvature is in [0,1], remap to [-1,1]
		float DecalCurvature = ( DecalBlendData._DecalCurvature * 2.0 ) - 1.0;
		DecalCurvature *= Decal._CurvatureStrength;
		// Remap back to [0,1]
		DecalCurvature = saturate( ( DecalCurvature * 0.5 ) + 0.5 );

		switch ( (EDecalCurvatureBlendMode)Decal._CurvatureBlendMode )
		{
			case EDecalCurvatureBlendMode::AddSub:
			{
				return ( DecalCurvature != 0.0 ) ? BlendAddSub( DecalBlendData._BaseCurvature, DecalCurvature ) : DecalBlendData._BaseCurvature;
			}
			case EDecalCurvatureBlendMode::HeightMax:
			{
				const float TransformedDecalHeight = GetTransformedDecalHeight( DecalBlendData._DecalHeight, EDecalHeightBlendMode::Max, Decal._GroundLevel, Decal._Strength );
				return ( TransformedDecalHeight > DecalBlendData._BaseHeight ) ? DecalCurvature : DecalBlendData._BaseCurvature;
			}
			case EDecalCurvatureBlendMode::HeightMin:
			{
				const float TransformedDecalHeight = GetTransformedDecalHeight( DecalBlendData._DecalHeight, EDecalHeightBlendMode::Min, Decal._GroundLevel, Decal._Strength );
				return ( TransformedDecalHeight < DecalBlendData._BaseHeight ) ? DecalCurvature : DecalBlendData._BaseCurvature;
			}
			
			default:
				return DecalBlendData._BaseCurvature;
		}
	}
#endif
]]
