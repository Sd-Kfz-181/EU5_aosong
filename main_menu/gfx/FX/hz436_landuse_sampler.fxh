# Native global vertex-compatible sampler. The actual PDX parser accepts # in .fxh.
TextureSampler HZ436LandusePlan
{
    Ref = PdxTexture4
    MagFilter = "Point"
    MinFilter = "Point"
    MipFilter = "Point"
    SampleModeU = "Clamp"
    SampleModeV = "Clamp"
    srgb = "no"
    file = "gfx/map/hz436_phase2_landuse.dds"
}
