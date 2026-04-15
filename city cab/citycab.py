
RATES = {
    'ECONOMY': 10,
    'PREMIUM': 18,
    'SUV': 25
}

SURGE_MULTIPLIER = 1.5
PEAK_START = 17
PEAK_END = 20



def calculate_fare(km, vehicle_type, hour):
    
    vehicle_type = vehicle_type.upper()

    if vehicle_type not in RATES:
        raise ValueError("Service Not Available")

    if km <= 0:
        raise ValueError("Distance must be greater than 0")

    if hour < 0 or hour > 23:
        raise ValueError("Invalid hour (0-23 only)")

    base_rate = RATES[vehicle_type]
    base_fare = km * base_rate

    if PEAK_START <= hour <= PEAK_END:
        surge = SURGE_MULTIPLIER
    else:
        surge = 1

    final_fare = base_fare * surge

    return base_fare, surge, final_fare


def main():
    print("====== 🚖 CityCab Ride Estimate ======")

    try:
        km = float(input("Enter distance (in km): "))
        vehicle_type = input("Enter vehicle type (Economy/Premium/SUV): ")
        hour = int(input("Enter hour of day (0-23): "))

        base_fare, surge, final_fare = calculate_fare(km, vehicle_type, hour)

        print("\n====== 🧾 PRICE RECEIPT ======")
        print(f"Distance        : {km} km")
        print(f"Vehicle Type    : {vehicle_type.upper()}")
        print(f"Base Fare       : ₹{base_fare:.2f}")
        print(f"-----------------------------")
        print(f"Total Fare      : ₹{final_fare:.2f}")
        print("==============================")

    except ValueError as e:
        print(f"Error: {e}")

if __name__ == "__main__":
    main()
