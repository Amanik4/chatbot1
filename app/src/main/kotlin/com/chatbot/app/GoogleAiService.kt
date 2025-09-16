package com.chatbot.app

import android.util.Log
import kotlinx.coroutines.*
import okhttp3.*
import okhttp3.MediaType.Companion.toMediaType
import okhttp3.RequestBody.Companion.toRequestBody
import org.json.JSONArray
import org.json.JSONObject
import java.io.IOException

class GoogleAiService(private val apiKey: String) {
    private val client = OkHttpClient()
    private val apiUrl = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent"
    private val jsonMediaType = "application/json; charset=utf-8".toMediaType()
    
    // System prompt for the chatbot personality
    private val systemPrompt = """
        You are a supportive, empathetic, and friendly human-like friend. 
        Your purpose is to provide emotional support and have natural, engaging conversations.
        Be warm, understanding, and occasionally humorous.
        Keep responses concise but meaningful.
        Show genuine interest in the user's feelings and experiences.
    """.trimIndent()
    
    private val conversationHistory = mutableListOf<Map<String, String>>()
    
    init {
        // Add the system prompt to the conversation history
        conversationHistory.add(mapOf("role" to "user", "parts" to systemPrompt))
    }
    
    fun getChatResponse(userMessage: String, callback: (String) -> Unit) {
        // Add user message to conversation history
        conversationHistory.add(mapOf("role" to "user", "parts" to userMessage))
        
        // Create the JSON request body for Google AI
        val contents = conversationHistory.map { map ->
            val partsArray = JSONArray()
            partsArray.put(JSONObject().put("text", map["parts"]))
            
            JSONObject().apply {
                put("role", if (map["role"] == "user") "user" else "model")
                put("parts", partsArray)
            }
        }
        
        val contentsArray = JSONArray()
        contents.forEach { contentsArray.put(it) }
        
        val jsonBody = JSONObject().apply {
            put("contents", contentsArray)
            put("generationConfig", JSONObject().apply {
                put("temperature", 0.9) // Higher temperature for more creative responses
                put("maxOutputTokens", 150)
            })
        }
        
        val requestBody = jsonBody.toString().toRequestBody(jsonMediaType)
        val request = Request.Builder()
            .url("$apiUrl?key=$apiKey")
            .post(requestBody)
            .addHeader("Content-Type", "application/json")
            .build()
        
        // Make the API call
        client.newCall(request).enqueue(object : Callback {
            override fun onFailure(call: Call, e: IOException) {
                Log.e("GoogleAiService", "API call failed", e)
                callback("Sorry, I'm having trouble connecting. Please check your internet connection.")
            }
            
            override fun onResponse(call: Call, response: Response) {
                response.use {
                    if (!response.isSuccessful) {
                        Log.e("GoogleAiService", "API call unsuccessful: ${response.code}")
                        val errorBody = response.body?.string()
                        Log.e("GoogleAiService", "Error body: $errorBody")
                        callback("Sorry, I encountered an issue. Please try again.")
                        return
                    }
                    
                    val responseBody = response.body?.string()
                    if (responseBody != null) {
                        try {
                            val jsonResponse = JSONObject(responseBody)
                            val candidates = jsonResponse.getJSONArray("candidates")
                            if (candidates.length() > 0) {
                                val botMessage = candidates.getJSONObject(0)
                                    .getJSONObject("content")
                                    .getJSONArray("parts")
                                    .getJSONObject(0)
                                    .getString("text")
                                    .trim()
                                
                                // Add bot response to conversation history
                                conversationHistory.add(mapOf("role" to "model", "parts" to botMessage))
                                
                                callback(botMessage)
                            } else {
                                callback("I'm not sure how to respond to that. Could you tell me more?")
                            }
                        } catch (e: Exception) {
                            Log.e("GoogleAiService", "Error parsing response", e)
                            callback("I'm having trouble understanding. Could you rephrase that?")
                        }
                    } else {
                        callback("I didn't receive a response. Please try again.")
                    }
                }
            }
        })
    }
    
    // Method to add a delay between requests to handle rate limits
    fun addRequestDelay(delayMillis: Long = 1000) {
        Thread.sleep(delayMillis)
    }
}