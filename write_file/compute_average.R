# Read the dataset
input_data <- read.csv('/home/rwegener/SockeyeWorkshop/write_file/fake_data.csv')
sprintf('input dataframe %s', input_data)

# Compute the average value of the dataset
mean_value <- mean(input_data$observations)
cat('mean value is', mean_value)

# Save the computed mean to a file
print('Saving output value')

output_folder <- getwd()
cat('output_folder', output_folder, '\n')
cat(mean_value, file=file.path(output_folder, 'mean.txt'))

print('Processing complete')
