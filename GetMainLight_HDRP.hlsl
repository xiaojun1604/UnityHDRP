#ifndef GET_MAIN_LIGHT_HDRP_INCLUDED
#define GET_MAIN_LIGHT_HDRP_INCLUDED
#define UNITY_LIGHTING_INCLUDED

// 获取主光源的方向和颜色 (HDRP 特供安全版)
void GetMainLight_float(out float3 Direction, out float3 Color)
{
    #ifdef SHADERGRAPH_PREVIEW
        Direction = normalize(float3(1, 1, -0.4));
        Color = float3(1, 1, 1);
    
    #else
        
        #if defined(UNITY_LIGHTING_INCLUDED)
        
            if (_DirectionalLightCount > 0)
            {
                // 取第一个被激活的方向光作为主光源
                Direction = -_DirectionalLightDatas[0].forward.xyz;
                Color = _DirectionalLightDatas[0].color;
            }
            else
            {
                Direction = float3(0, 1, 0);
                Color = float3(0, 0, 0);
            }
            
        // 如果是在计算阴影、计算景深深度、或者是 Unlit 无光照材质中：
        // 优雅地返回默认死值，彻底规避类似 "Undefined punctual shadow filter" 的编译报错！
        #else
            Direction = float3(0, 1, 0);
            Color = float3(0, 0, 0);
        #endif

    #endif
}

#endif // GET_MAIN_LIGHT_HDRP_INCLUDED
