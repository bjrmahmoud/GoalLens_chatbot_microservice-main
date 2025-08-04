# ⚽ GoalLens - Phase 2: Chatbot Microservice

## 🚀 Introduction
Phase 2 focused on integrating the chatbot as a separate microservice, enabling modularity and easy management. The goal was to equip the app with conversational AI capabilities while ensuring clear communication with the backend via APIs. This phase emphasized practical implementation, ensuring the chatbot could use both models llava anad llama and answering the users question.


![Home Screen](assets/overview.png)

![Chat Screen](assets/overview2.png)

## 🛠️ Technologies and Steps Used

### 1. AI Local Server Creation
A dedicated local AI server was set up using **Ollama**, with the following models installed to handle diverse user queries:
- **Llama 3B**
- **Llava 7B**

The AI server was containerized and managed using **Docker** to ensure efficient and isolated deployment. Docker provided the flexibility to run the server seamlessly across different environments.

### 2. Graphical Interface via Open Web UI
To facilitate the development and testing phases, a **graphical interface** was implemented using **Open Web UI**. This intuitive interface allowed for easy management of the AI server and interaction with the models during the development phase.

### 3. API Integration with Flutter App
The local AI server was configured to use an **API key** for secure communication between the Flutter app and the backend AI server. The following updates were made to the Flutter app:
- **Home Page**: A home page was added to introduce the chatbot functionality to users.
- **Chat Pages**: Dedicated chat pages were created to enable interactive conversations with the AI models.

These additions allowed the Flutter app to leverage the powerful AI capabilities, enabling a seamless and interactive user experience.

## 👨‍💻 Key Features
- **Modular Architecture**: The chatbot operates as an independent microservice, making it easier to scale and update without disrupting the main app.
- **Efficient Communication**: Communication between the Flutter app and the AI server is secured with API keys, ensuring safe and efficient data exchange.
- **Interactive Chat Interface**: Users can engage in dynamic conversations with the AI models via the integrated chat pages in the Flutter app.

## 📦 Requirements

Before running the chatbot microservice, ensure you have the following:

### Software and Tools
- **Python 3.8 or higher**: For the AI server and microservice scripts.
- **Docker**: To containerize and run the local AI server.
- **Ollama**: For managing AI models (Llama 3B and Llava 7B).
- **Open Web UI**: For graphical management of the AI server.
- **Flutter SDK**: For building and running the Flutter app.

### Dependencies
- **Python Libraries**:
  - Every library mentioned in the `requirements.txt` file.
- **AI Models**:
  - Llama 3B
  - Llava 7B (download and set up via Ollama).

## 🚀 How to Run

Follow these steps to set up and run the chatbot microservice:

### 1. Clone the Repository
```bash
git clone https://github.com/your-username/GoalLens_chatbot_microservice.git
cd GoalLens_chatbot_microservice
```
### 2. Install Python Dependencies
Set up a Python virtual environment and install the required libraries for the backend:

1. **Create a Virtual Environment**:
   Run the following command to create a virtual environment:
   ```bash
   python -m venv venv
   venv\Scripts\activate
   ```
2. **Install Required Libraries**:
    Use the requirements.txt file to install the required dependencies:
    ```bash
   pip install -r requirements.txt
   ```
### 3. Run the Flutter App
Ensure the Flutter app is set up and the API keys are configured. Start the Flutter app:
```bash
flutter pub get
flutter run
```

## 🌟 Future Improvements
- **Model Updates**: Future phases may focus on enhancing the AI capabilities with newer models or customizations to suit specific user needs.
- **Performance Optimization**: As usage increases, optimizing the AI server and its communication with the app will be a key priority for better user experience.
- **Deployement**: To be able to link both phase 0 and 2 to the main front that is phase 1

## 📜 License

This project is licensed under the MIT License. Feel free to use and modify it for your own projects.

## 🙌 Contributing

Contributions are welcome! Please feel free to submit a pull request or open an issue.

## 📧 Contact

If you have any questions or need further assistance, feel free to reach out:

- **Email:** mahmoud.boujir0@gmail.com
- **GitHub:** https://github.com/bjrmahmoud