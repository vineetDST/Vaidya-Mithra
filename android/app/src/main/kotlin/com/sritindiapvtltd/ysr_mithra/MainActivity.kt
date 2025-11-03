package com.sritindiapvtltd.ysr_mithra

import android.content.Intent
import android.os.Bundle
import android.util.Log
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import org.w3c.dom.Document
import org.xml.sax.InputSource
import java.io.StringReader
import javax.xml.parsers.DocumentBuilderFactory
import com.sritindiapvtltd.ysr_mithra.util.EncryptionHelper
import com.sritindiapvtltd.ysr_mithra.security.RootUtils

class MainActivity: FlutterActivity() {

    private val CHANNEL = "com.sritindiapvtltd.ysr_mithra.security"

    private val FINGERPRINT_CHANNEL = "aadhaar.fingerprint.channel"
    private val REQUEST_RD_SERVICE = 1002
    private var resultCallback: MethodChannel.Result? = null

      override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, FINGERPRINT_CHANNEL).setMethodCallHandler { call, result ->
            if (call.method == "captureFingerprint") {
                resultCallback = result
                val selectedPackage = call.argument<String>("package")
                launchRDService(selectedPackage)
            } else {
                result.notImplemented()
            }
        }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "aadhaar.encryption.channel")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "encryptPid" -> {
                        val json = call.argument<String>("json") ?: ""
                        try {
                            val encrypted = EncryptionHelper.encryptJson(json)
                            result.success(encrypted)
                        } catch (e: Exception) {
                            result.error("ENCRYPTION_ERROR", e.message, null)
                        }
                    }
                    else -> result.notImplemented()
                }
            }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "isDeviceRooted" -> {
                    val rooted = RootUtils.isDeviceRooted(this)
                    result.success(rooted)
                }
                else -> result.notImplemented()
            }
        }
    }

    private fun launchRDService(packageName: String?) {
        if (packageName == null) {
            resultCallback?.error("INVALID_PACKAGE", "Package not provided", null)
            resultCallback = null
            return
        }

//        val pidOptions = """
//        <PidOptions ver="1.0">
//          <Opts env="P" fCount="1" fType="0" format="1" pidVer="2.0" timeout="15000" posh="UNKNOWN"/>
//        </PidOptions>
//    """.trimIndent()
//        <CustOpts><Param name="mantrakey" value="" /></CustOpts>
        val pidOptions = """
        <?xml version="1.0"?>
        <PidOptions ver="1.0">
          <Opts fCount="1" fType="2" iCount="0" pCount="0" pgCount="2" format="0" pidVer="2.0" timeout="10000" pTimeout="20000" posh="UNKNOWN" env="P" />
        <CustOpts><Param name="mantrakey" value="" /></CustOpts>
        </PidOptions>
    """.trimIndent()

        val captureIntent = Intent("in.gov.uidai.rdservice.fp.CAPTURE").apply {
            setPackage(packageName)
            putExtra("PID_OPTIONS", pidOptions)
        }

        try {
            Log.d("RDService", "Launching RDService from package: $packageName")
            startActivityForResult(captureIntent, REQUEST_RD_SERVICE)
        } catch (e: Exception) {
            Log.e("RDService", "Failed to launch RDService: ${e.message}")
            resultCallback?.error("RD_ERROR", "Failed to launch RDService", null)
            resultCallback = null
        }
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)

        if (requestCode == REQUEST_RD_SERVICE && data != null) {
            val pidData = data.getStringExtra("PID_DATA") ?: ""
            val uid = "" // Optional, if UID is needed in future

            val (errCode, errInfo) = parsePIDError(pidData)

            if (errCode != "0") {
                Log.e("RDService", "Capture failed: $errInfo")
                resultCallback?.error("CAPTURE_FAILED", errInfo, null)
                resultCallback = null
                return
            }

//            val jsondata = buildPidJson(uid, pidData)
            Log.d("PID_JSON", pidData)

            resultCallback?.success(pidData)
            resultCallback = null
        } else {
            resultCallback?.error("NO_RESPONSE", "No response from RD service", null)
            resultCallback = null
        }
    }





    private fun buildPidJson(uid: String, rawPidData: String): String {
        val fullPidXml = if (rawPidData.startsWith("<?xml")) {
            rawPidData
        } else {
            "<?xml version=\"1.0\"?>$rawPidData"
        }

        val escapedXml = fullPidXml
            .replace("\\", "\\\\")
            .replace("\"", "\\\"")
            .replace("\n", "\\n")
            .replace("\r", "")

//        return """{
//          "pid": "$escapedXml"
//        }""".trimIndent()

        return escapedXml
    }

    private fun parsePIDError(pidXml: String): Pair<String, String> {
        return try {
            val factory = DocumentBuilderFactory.newInstance()
            val builder = factory.newDocumentBuilder()
            val input = InputSource(StringReader(pidXml))
            val doc: Document = builder.parse(input)

            val respNode = doc.getElementsByTagName("Resp").item(0)
            val errCode = respNode.attributes.getNamedItem("errCode").nodeValue
            val errInfo = respNode.attributes.getNamedItem("errInfo").nodeValue

            Pair(errCode, errInfo)
        } catch (e: Exception) {
            Log.e("RDService", "Error parsing PID XML: ${e.message}")
            Pair("-1", "Failed to parse PID XML: ${e.message}")
        }
    }
}
