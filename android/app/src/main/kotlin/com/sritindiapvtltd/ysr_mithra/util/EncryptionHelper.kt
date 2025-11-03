package com.sritindiapvtltd.ysr_mithra.util

import android.util.Base64
import java.security.SecureRandom
import javax.crypto.Cipher
import javax.crypto.spec.GCMParameterSpec
import javax.crypto.spec.SecretKeySpec

object EncryptionHelper {
    private const val SECRET_KEY = "Wn4rT8yQ1uH6pK3sL9bD7fV2xG5mC0zR" // 32 bytes
    private const val TRANSFORMATION = "AES/GCM/NoPadding"
    private const val AES = "AES"

    fun encryptJson(plainText: String): String {
        val keySpec = SecretKeySpec(SECRET_KEY.toByteArray(Charsets.UTF_8), AES)

        // 12-byte IV (recommended)
        val iv = ByteArray(12)
        SecureRandom().nextBytes(iv)

        val cipher = Cipher.getInstance(TRANSFORMATION)
        val gcmSpec = GCMParameterSpec(128, iv) // 128-bit tag
        cipher.init(Cipher.ENCRYPT_MODE, keySpec, gcmSpec)

        val cipherText = cipher.doFinal(plainText.toByteArray(Charsets.UTF_8))

        // store IV + cipherText (cipherText already includes the tag)
        val combined = iv + cipherText
//        print("combined: $combined");
        return Base64.encodeToString(combined, Base64.NO_WRAP)
    }
}