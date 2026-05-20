#### DOWNLOAD ############################################

## climate normals from WorldClim (1970-2000)
## Elevation 
## Species occurrence data for "Rubus arcticus" from GBIF
## Run on Sockeye from the login node using the apptainer shell

# apptainer shell /arc/software/apptainer_images/rstudio/rstudio_4.4.2.sif

########################################################
# .libPaths("/arc/project/your_alloc_code/your_user_id/geoenv")
.libPaths("/arc/project/st-islahms-1/rwegener/geoenv")

library(terra)        # for raster data
library(geodata)      # for world clim & elevation data
library(rgbif)        # for biodiversity data

# To use set your download location
input_dir <- "/home/user/SockeyeWorkshop/input_data"
dir.create(input_dir) # create folder to download data to

#### WORLDCLIM HISTORIC CLIMATE NORMALS ####
## climate normals 1970-2000
print('downloading historic climate normals')
climate_canada = worldclim_country("Canada", var = "bio", res = 0.5, path = input_dir)

#### TOPOGRAPHY ####
# align and resample to match climate 
print('downloading and resampling elevation')
elev_global = elevation_30s(country = "Canada", path = input_dir) %>%
  resample(., climate_canada[[1]]) %>%
  crop(., climate_canada[[1]], mask = T) %>%
  writeRaster(., file.path(input_dir, "elevation/can_elevation_resample.tif"))

#### GBIF OCCURENCE DATA ####
print('downloading raspberry occurrence')
## Arctic Raspberry occurrence for all of Canada 
occurence = occ_search(scientificName = "Rubus arcticus", 
                       hasCoordinate = TRUE, 
                       country = "CA",
                       limit = 10000)$data

# write occurrence points as shapefile
occurence_points = vect(occurence, geom = c("decimalLongitude", "decimalLatitude"), crs = "EPSG:4326") %>% project(., climate_canada) %>%
  writeVector(., file.path(input_dir, "rubus_arctica_occurenece.shp"))

print('processing complete')
