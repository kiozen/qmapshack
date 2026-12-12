from osgeo import gdal,osr
import numpy as np
d=gdal.GetDriverByName("GTiff").Create("maps/white.tif",1200,1200,3); s=osr.SpatialReference(); s.ImportFromEPSG(3857); d.SetProjection(s.ExportToWkt())
import math
x=math.radians(10.505)*6378137; y=math.log(math.tan(math.pi/4+math.radians(47.515)/2))*6378137
d.SetGeoTransform([x-6000,10,0,y+6000,0,-10])
for b in (1,2,3): d.GetRasterBand(b).WriteArray(np.full((1200,1200),235,np.uint8))
