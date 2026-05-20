#### RUN SPECIES DISTRIBUTION MODEL #####
# Use the virtual environment 
.libPaths("/arc/project/st-islahms-1/rwegener/geoenv440")
print('set lib path')
library(dplyr)
library(ranger)
library(terra)
# library(terra)
# library(dplyr)        # for data manipulation
# library(ranger)       # for random forest SDM
print('loaded libraries')

# setwd("/Users/rwegener/repos/SockeyeWorkshop")
# Does this error on Sockeye?
input_dir <- "/home/rwegener/SockeyeWorkshop/input_data"
output_dir <- getwd()  # scratch folder for this job

# climate
climate = rast(file.path(input_dir, "climate/wc2.1_country/CAN_wc2.1_30s_bio.tif"))
# elevation
elevation = rast(file.path(input_dir, "elevation/can_elevation_resample.tif"))
# occurrence
occurence_points = vect(file.path(input_dir, "rubus_arctica_occurenece.shp"))

# Rename climate layers
names(climate) = c(
  "Annual_Mean_Temperature", "Mean_Diurnal_Range", "Isothermality", 
  "Temperature_Seasonality", "Max_Temperature_of_Warmest_Month", 
  "Min_Temperature_of_Coldest_Month", "Temperature_Annual_Range", 
  "Mean_Temperature_of_Wettest_Quarter", "Mean_Temperature_of_Driest_Quarter", 
  "Mean_Temperature_of_Warmest_Quarter", "Mean_Temperature_of_Coldest_Quarter", 
  "Annual_Precipitation", "Precipitation_of_Wettest_Month", 
  "Precipitation_of_Driest_Month", "Precipitation_Seasonality", 
  "Precipitation_of_Wettest_Quarter", "Precipitation_of_Driest_Quarter", 
  "Precipitation_of_Warmest_Quarter", "Precipitation_of_Coldest_Quarter"
)

# Extract climate and elevation at each occurrence
sdm_data = terra::extract(c(climate, elevation), occurence_points, xy = T) %>% # extract raster values at each point
  mutate(response = 1)

## create random background points to compare against occurrence
## same number of background points compared to true occurrence 
set.seed(1) # Set seed for reproducibility
random_points = spatSample(c(climate, elevation), size = length(occurence_points), method = "random", xy = T) %>%
  mutate(response = 0)

# Merge occurrence & background (psuedo-absence)
sdm_data = bind_rows(sdm_data[2:24], random_points)

# write the input RF data to csv 
# includes x,y locations so points can be mapped later
write.csv(sdm_data, file.path(output_dir, "sdm_data.csv"))

# subset to just the predictors
sdm_data = sdm_data %>% select(c(Annual_Mean_Temperature:Precipitation_of_Coldest_Quarter, response))
# label column names
sdm_data$response <- factor(sdm_data$response, levels = c(0, 1), labels = c("absent", "present"))

# Train random forests model
sdm_rf = ranger::ranger(response ~.,
                        data = sdm_data,
                        num.trees = 500,
                        importance = 'permutation',
                        scale.permutation.importance = T,
                        probability = T,
                        mtry = 7)

## Use the RF to predict occurrence probability over all of Canada
# 16 min wall time to run all of Canada on 1 core, ~18-20 GB RAM (my computer's max)
n_cores = 1
terra::predict(
  c(climate, elevation), 
  model = sdm_rf, 
  cores = n_cores,
  na.rm=TRUE,
  filename = file.path(output_dir, "rubus_arcticus_occurrence_probability.tif"), 
  overwrite=TRUE
)

# An example using system.time() for testing:
# system.time({
#   terra::predict(
#     c(climate, elevation), 
#     model = sdm_rf, 
#     cores = n_cores, 
#     filename = "rubus_arcticus_occurrence_probability.tif", 
#     overwrite=TRUE
#     )
# })
