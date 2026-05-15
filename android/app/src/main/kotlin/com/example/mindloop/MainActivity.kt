package com.example.mindloop

import android.content.Context
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.security.KeyStore
import javax.crypto.Cipher
import javax.crypto.KeyGenerator
import javax.crypto.SecretKey
import javax.crypto.spec.GCMParameterSpec
import android.util.Base64

class MainActivity : FlutterActivity() {
    private val channelName = "mindloop/secure_store"
    private val keyAlias = "mindloop_ai_key"
    private val prefsName = "mindloop_secure_store"
    private val apiKeyValue = "api_key_value"
    private val apiKeyIv = "api_key_iv"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName)
            .setMethodCallHandler { call, result ->
                try {
                    when (call.method) {
                        "readApiKey" -> result.success(readApiKey())
                        "writeApiKey" -> {
                            writeApiKey(call.arguments as? String ?: "")
                            result.success(null)
                        }
                        "clearApiKey" -> {
                            clearApiKey()
                            result.success(null)
                        }
                        else -> result.notImplemented()
                    }
                } catch (error: Exception) {
                    result.error("SECURE_STORE_ERROR", error.message, null)
                }
            }
    }

    private fun readApiKey(): String {
        val prefs = getSharedPreferences(prefsName, Context.MODE_PRIVATE)
        val encrypted = prefs.getString(apiKeyValue, null) ?: return ""
        val iv = prefs.getString(apiKeyIv, null) ?: return ""
        val cipher = Cipher.getInstance("AES/GCM/NoPadding")
        cipher.init(
            Cipher.DECRYPT_MODE,
            getOrCreateSecretKey(),
            GCMParameterSpec(128, Base64.decode(iv, Base64.NO_WRAP))
        )
        val plain = cipher.doFinal(Base64.decode(encrypted, Base64.NO_WRAP))
        return String(plain, Charsets.UTF_8)
    }

    private fun writeApiKey(apiKey: String) {
        if (apiKey.isBlank()) return
        val cipher = Cipher.getInstance("AES/GCM/NoPadding")
        cipher.init(Cipher.ENCRYPT_MODE, getOrCreateSecretKey())
        val encrypted = cipher.doFinal(apiKey.toByteArray(Charsets.UTF_8))
        getSharedPreferences(prefsName, Context.MODE_PRIVATE)
            .edit()
            .putString(apiKeyValue, Base64.encodeToString(encrypted, Base64.NO_WRAP))
            .putString(apiKeyIv, Base64.encodeToString(cipher.iv, Base64.NO_WRAP))
            .apply()
    }

    private fun clearApiKey() {
        getSharedPreferences(prefsName, Context.MODE_PRIVATE)
            .edit()
            .remove(apiKeyValue)
            .remove(apiKeyIv)
            .apply()
    }

    private fun getOrCreateSecretKey(): SecretKey {
        val keyStore = KeyStore.getInstance("AndroidKeyStore")
        keyStore.load(null)
        val existing = keyStore.getEntry(keyAlias, null) as? KeyStore.SecretKeyEntry
        if (existing != null) return existing.secretKey

        val keyGenerator = KeyGenerator.getInstance(
            KeyProperties.KEY_ALGORITHM_AES,
            "AndroidKeyStore"
        )
        val spec = KeyGenParameterSpec.Builder(
            keyAlias,
            KeyProperties.PURPOSE_ENCRYPT or KeyProperties.PURPOSE_DECRYPT
        )
            .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
            .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE)
            .setRandomizedEncryptionRequired(true)
            .build()
        keyGenerator.init(spec)
        return keyGenerator.generateKey()
    }
}
