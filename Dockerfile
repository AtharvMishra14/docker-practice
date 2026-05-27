# Step 1: Start with an official lightweight Python runtime environment
FROM python:3.9-slim

# Step 2: Set the working directory inside the container
WORKDIR /app

# Step 3: Copy the requirements file into the container
COPY requirements.txt .

# Step 4: Install the dependencies inside the container
RUN pip install --no-cache-dir -r requirements.txt

# Step 5: Copy the rest of your local code into the container
COPY . .

# Step 6: Expose the port the app runs on
EXPOSE 5000

# Step 7: Specify the command to run when the container starts
CMD ["python", "app.py"]