# Use official Python base image
FROM python:3.12-slim

# Set working directory
WORKDIR /app

# Install Chrome, the matching ChromeDriver and Selenium
RUN apt-get update && apt-get install -y wget unzip \
    && wget https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb \
    && apt-get install -y ./google-chrome-stable_current_amd64.deb \
    && CHROME_VERSION=$(google-chrome --version | awk '{print $3}') \
    && echo "Chrome version: $CHROME_VERSION" \
    && wget https://storage.googleapis.com/chrome-for-testing-public/$CHROME_VERSION/linux64/chromedriver-linux64.zip \
    && unzip chromedriver-linux64.zip \
    && mv chromedriver-linux64/chromedriver /usr/bin/chromedriver \
    && chown root:root /usr/bin/chromedriver \
    && chmod +x /usr/bin/chromedriver \
    && pip install --no-cache-dir selenium webdriver-manager \
    && rm -rf chromedriver-linux64.zip chromedriver-linux64 google-chrome-stable_current_amd64.deb /var/lib/apt/lists/*

# Copy application code
COPY firsttest.py .

# Run the application
CMD ["python", "firsttest.py"]
