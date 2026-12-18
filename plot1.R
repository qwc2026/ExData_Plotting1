#load data
unzip("exdata_data_household_power_consumption.zip")
power_data <- read.table("household_power_consumption.txt", header = TRUE, sep=";", na.strings="?")

#Convert the Date column into Date object, subsetting data from the dates 2007-02-01 and 2007-02-02
power_data$Date <- as.Date(power_data$Date, format ="%d/%m/%Y")
filtered_data <- subset(power_data, Date == "2007-02-01" | Date == "2007-02-02")

#Open PNG graphics device, create histogram and close graphic device
png(filename = "plot1.png", width = 480, height = 480)
hist(filtered_data$Global_active_power, 
     col = "red", 
     main = "Global Active Power", 
     xlab = "Global Active Power (kilowatts)", 
     ylab = "Frequency")
dev.off()