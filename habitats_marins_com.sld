<?xml version="1.0" encoding="UTF-8"?>
<StyledLayerDescriptor version="1.0.0" xmlns="http://www.opengis.net/sld" xmlns:ogc="http://www.opengis.net/ogc" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://www.opengis.net/sld StyledLayerDescriptor.xsd">
  <NamedLayer><Name>habitats_marins_com</Name><UserStyle><Name>habitats_marins_com</Name><FeatureTypeStyle>

      <Rule>
        <Name>1170</Name>
        <Title>1170 - Esculls</Title>
        <ogc:Filter><ogc:PropertyIsEqualTo><ogc:PropertyName>codi_hic</ogc:PropertyName><ogc:Literal>1170</ogc:Literal></ogc:PropertyIsEqualTo></ogc:Filter>
        <PolygonSymbolizer>
          <Fill><CssParameter name="fill">#8b4513</CssParameter><CssParameter name="fill-opacity">0.85</CssParameter></Fill>
          <Stroke><CssParameter name="stroke">#232323</CssParameter><CssParameter name="stroke-width">0.5</CssParameter></Stroke>
        </PolygonSymbolizer>
      </Rule>
      <Rule>
        <Name>-</Name>
        <Title>Sense classificar</Title>
        <ogc:Filter><ogc:PropertyIsEqualTo><ogc:PropertyName>codi_hic</ogc:PropertyName><ogc:Literal>-</ogc:Literal></ogc:PropertyIsEqualTo></ogc:Filter>
        <PolygonSymbolizer>
          <Fill><CssParameter name="fill">#c8c8c8</CssParameter><CssParameter name="fill-opacity">0.85</CssParameter></Fill>
          <Stroke><CssParameter name="stroke">#232323</CssParameter><CssParameter name="stroke-width">0.5</CssParameter></Stroke>
        </PolygonSymbolizer>
      </Rule>
    </FeatureTypeStyle></UserStyle></NamedLayer>
</StyledLayerDescriptor>