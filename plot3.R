#load data
unzip("exdata_data_household_power_consumption.zip")
power_data <- read.table("household_power_consumption.txt", header = TRUE, sep=";", na.strings="?")

#Convert the Date column into Date object, subsetting data from the dates 2007-02-01 and 2007-02-02
power_data$Date <- as.Date(power_data$Date, format ="%d/%m/%Y")
filtered_data <- subset(power_data, Date == "2007-02-01" | Date == "2007-02-02")
filtered_data$Datetime <- paste(filtered_data$Date, filtered_data$Time)
filtered_data$Datetime <- strptime(filtered_data$Datetime, format = "%Y-%m-%d %H:%M:%S")

#Open PNG graphics device, create graph, fix axis, legend and close graphic device
png("plot3.png", width = 480, height = 480)
plot(filtered_data$Datetime, filtered_data$Sub_metering_1, 
     type = "l", 
     col = "black", 
     xlab="", 
     ylab="Energy sub metering",
     xaxt = "n")
lines(filtered_data$Datetime, filtered_data$Sub_metering_2, 
      col = "red")
lines(filtered_data$Datetime, filtered_data$Sub_metering_3, 
      col = "blue")
axis(1, 
     at = as.POSIXct(c("2007-02-01",
                       "2007-02-02",
                       "2007-02-03")),
     labels = c("Thu", "Fri", "Sat"))
legend("topright", legend= c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"), 
       col = c("black", "red", "blue"), lty=1)

dev.off()
