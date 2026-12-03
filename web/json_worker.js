self.onmessage = function (event) {
  try {
    // Receive JSON string
    const jsonString = event.data;

    // Heavy JSON parsing happens here
    const users = JSON.parse(jsonString);

    // Send parsed data back to Flutter
    self.postMessage(users);
  } catch (error) {
    self.postMessage({
      error: error.message,
    });
  }
};
