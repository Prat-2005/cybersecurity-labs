# Weather Advisory

## Objective

Combine temperature and weather-condition inputs to provide a relevant weather advisory.

## Setup and Tools

- **Environment:** Bash
- **Platform:** LabEx
- **Script:** [weather_advisory.sh](weather_advisory.sh)
- **Valid conditions:** `sunny`, `rainy`, `stormy`

## Methodology

1. Make the script executable and run it:

   ```bash
   chmod +x weather_advisory.sh
   ./weather_advisory.sh
   ```

2. Enter a temperature and weather condition.
3. Test sunny, rainy and stormy weather.
4. For sunny weather, test temperatures in the cold, pleasant and extreme-heat ranges.

## Findings and Evidence

| Test | Temperature | Condition | Result |
|---|---:|---|---|
| Pleasant | 33°F | Sunny | `PLEASANT WEATHER!` |
| Rain | Sample rain input | Rainy | `RAIN ADVISORY!` |
| Extreme heat | 35°F or higher | Sunny | `EXTREME HEAT WARNING!` |
| Cold | 10°F or lower | Sunny | `COLD WEATHER WARNING!` |

![Pleasant weather result](01-pleasant.png)
![Rain advisory result](02-rain.png)
![Extreme heat warning](03-heat.png)
![Cold weather warning](04-cold.png)

## Key Takeaways

- Weather conditions should be tested before applying temperature ranges.
- Numeric comparisons determine the correct temperature advisory.
- Stormy and rainy conditions use separate top-level safety messages.
- Input validation could be extended to reject unknown conditions and non-numeric temperatures.
