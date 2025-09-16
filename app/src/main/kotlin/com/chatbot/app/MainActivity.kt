package com.chatbot.app

import android.os.Bundle
import android.view.View
import android.widget.Button
import android.widget.EditText
import android.widget.TextView
import androidx.appcompat.app.AppCompatActivity
import androidx.lifecycle.lifecycleScope
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView
import kotlinx.coroutines.*

class MainActivity : AppCompatActivity() {
    
    private lateinit var messagesRecyclerView: RecyclerView
    private lateinit var messageEditText: EditText
    private lateinit var sendButton: Button
    private lateinit var chatAdapter: ChatAdapter
    
    private lateinit var googleAiService: GoogleAiService
    private val messages = mutableListOf<Message>()
    
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)
        
        // Initialize views
        initViews()
        
        // Initialize the Google AI service (you'll need to add your API key in local.properties)
        val apiKey = getApiKey()
        if (apiKey.isNotEmpty() && apiKey != "\"\"") {
            googleAiService = GoogleAiService(apiKey)
            setupChat()
        } else {
            // Add an error message to the chat if API key is missing
            addMessageToChat(Message("Error: API key not found. Please add your Google AI API key to local.properties", false))
        }
    }
    
    private fun initViews() {
        messagesRecyclerView = findViewById(R.id.messagesRecyclerView)
        messageEditText = findViewById(R.id.messageEditText)
        sendButton = findViewById(R.id.sendButton)
        
        chatAdapter = ChatAdapter(messages)
        messagesRecyclerView.apply {
            adapter = chatAdapter
            layoutManager = LinearLayoutManager(this@MainActivity)
        }
        
        sendButton.setOnClickListener {
            sendMessage()
        }
        
        // Allow sending message with Enter key
        messageEditText.setOnEditorActionListener { _, _, _ ->
            sendMessage()
            true
        }
    }
    
    private fun setupChat() {
        // Add a welcome message from the bot
        val welcomeMessage = Message(getString(R.string.welcome_message), false)
        addMessageToChat(welcomeMessage)
    }
    
    private fun sendMessage() {
        val messageText = messageEditText.text.toString().trim()
        if (messageText.isNotEmpty()) {
            // Add user message to chat
            val userMessage = Message(messageText, true)
            addMessageToChat(userMessage)
            
            // Clear input field
            messageEditText.text.clear()
            
            // Show typing indicator
            showTypingIndicator()
            
            // Get response from Google AI API
            lifecycleScope.launch(Dispatchers.IO) {
                googleAiService.getChatResponse(messageText) { botResponse ->
                    // Update UI on main thread
                    runOnUiThread {
                        // Hide typing indicator and add bot response
                        addMessageToChat(Message(botResponse, false))
                    }
                }
            }
        }
    }
    
    private fun addMessageToChat(message: Message) {
        messages.add(message)
        chatAdapter.notifyItemInserted(messages.size - 1)
        // Scroll to the bottom to show the new message
        messagesRecyclerView.scrollToPosition(messages.size - 1)
    }
    
    private fun showTypingIndicator() {
        // In a more advanced implementation, you could show a typing indicator here
        // For now, we'll just add a small delay to simulate thinking
        lifecycleScope.launch(Dispatchers.IO) {
            delay(1000) // 1 second delay
        }
    }
    
    private fun getApiKey(): String {
        // In a real implementation, you would read this from local.properties
        // For security reasons, never hardcode API keys in source code
        // This is just a placeholder - you'll need to implement proper key management
        return BuildConfig.GOOGLE_AI_API_KEY
    }
}