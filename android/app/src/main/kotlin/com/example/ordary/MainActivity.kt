
package com.example.ordary

import android.content.ComponentName
import android.content.Intent
import android.content.pm.ApplicationInfo
import android.content.pm.PackageManager
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    companion object {
        private const val CHANNEL = "com.example.ordary/seasonal_icon"

        private const val ICON_DEFAULT = "default"
        private const val ICON_HAPPY_NEW_YEAR = "happy_new_year"

        private const val ALIAS_DEFAULT =
            "com.example.ordary.MainActivityDefault"

        private const val ALIAS_HAPPY_NEW_YEAR =
            "com.example.ordary.MainActivityHappyNewYear"
    }

    private var launchingComponent: ComponentName? = null
    private val pendingDisableAliases = mutableSetOf<ComponentName>()

    override fun onCreate(savedInstanceState: Bundle?) {
        launchingComponent = intent?.component
        super.onCreate(savedInstanceState)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        intent.component?.let {
            launchingComponent = it
        }
    }

    override fun onStop() {
        super.onStop()

        if (!isChangingConfigurations) {
            flushPendingAliasDisables()
        }
    }

    override fun onDestroy() {
        if (isFinishing && !isChangingConfigurations) {
            flushPendingAliasDisables()
        }

        super.onDestroy()
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            CHANNEL
        ).setMethodCallHandler { call, result ->

            when (call.method) {
                "getCurrentIcon" -> {
                    result.success(getCurrentIconKey())
                }

                "setAppIcon" -> {
                    val requestedKey =
                        call.argument<String>("icon") ?: ICON_DEFAULT

                    try {
                        result.success(applyAppIcon(requestedKey))
                    } catch (e: Exception) {
                        result.error(
                            "ICON_SWITCH_FAILED",
                            e.message,
                            null
                        )
                    }
                }

                else -> result.notImplemented()
            }
        }
    }

    private fun getCurrentIconKey(): String? {
        if (isDebuggableBuild()) return ICON_DEFAULT
        val defaultComponent = ComponentName(this, ALIAS_DEFAULT)
        val happyNewYearComponent = ComponentName(this, ALIAS_HAPPY_NEW_YEAR)
        val defaultEnabled = isAliasEnabled(defaultComponent, defaultEnabled = true)
        val happyEnabled = isAliasEnabled(happyNewYearComponent, defaultEnabled = false)

        // Return null when zero or both aliases are enabled so setAppIcon runs
        // and restores a clean single-alias launcher state.
        return when {
            happyEnabled && !defaultEnabled -> ICON_HAPPY_NEW_YEAR
            defaultEnabled && !happyEnabled -> ICON_DEFAULT
            else -> null
        }
    }

    private fun applyAppIcon(rawKey: String): Boolean {
        if (isDebuggableBuild()) return false

        val targetKey =
            if (rawKey == ICON_HAPPY_NEW_YEAR) {
                ICON_HAPPY_NEW_YEAR
            } else {
                ICON_DEFAULT
            }

        val defaultComponent = ComponentName(this, ALIAS_DEFAULT)
        val happyNewYearComponent =
            ComponentName(this, ALIAS_HAPPY_NEW_YEAR)

        val targetComponent =
            if (targetKey == ICON_HAPPY_NEW_YEAR) {
                happyNewYearComponent
            } else {
                defaultComponent
            }

        val previousComponent =
            if (targetKey == ICON_HAPPY_NEW_YEAR) {
                defaultComponent
            } else {
                happyNewYearComponent
            }

        val targetDefaultEnabled = targetKey == ICON_DEFAULT
        val previousDefaultEnabled = targetKey == ICON_HAPPY_NEW_YEAR

        // Cancel a pending disable if this alias is requested again.
        pendingDisableAliases.remove(targetComponent)

        val targetAlreadyEnabled =
            isAliasEnabled(targetComponent, targetDefaultEnabled)

        val previousAlreadyEnabled =
            isAliasEnabled(previousComponent, previousDefaultEnabled)

        if (targetAlreadyEnabled && !previousAlreadyEnabled) {
            return false
        }

        // Enable the new icon first.
        if (!targetAlreadyEnabled) {
            setAliasState(targetComponent, true)
        }

        // Never disable the alias that launched the current activity
        // while that activity is still running.
        if (previousAlreadyEnabled) {
            if (previousComponent == launchingComponent) {
                pendingDisableAliases.add(previousComponent)
            } else {
                setAliasState(previousComponent, false)
            }
        }

        return true
    }


    private fun flushPendingAliasDisables() {
        val aliasesToDisable = pendingDisableAliases.toList()
        pendingDisableAliases.clear()

        aliasesToDisable.forEach { component ->
            val defaultEnabled = component.className == ALIAS_DEFAULT
            if (isAliasEnabled(component, defaultEnabled)) {
                setAliasState(component, false)
            }
        }
    }

    private fun isDebuggableBuild(): Boolean =
        (applicationInfo.flags and ApplicationInfo.FLAG_DEBUGGABLE) != 0


    private fun isAliasEnabled(
        component: ComponentName,
        defaultEnabled: Boolean
    ): Boolean {

        return when (
            packageManager.getComponentEnabledSetting(component)
        ) {
            PackageManager.COMPONENT_ENABLED_STATE_ENABLED -> true

            PackageManager.COMPONENT_ENABLED_STATE_DISABLED -> false

            PackageManager.COMPONENT_ENABLED_STATE_DEFAULT ->
                defaultEnabled

            else -> false
        }
    }

    private fun setAliasState(
        component: ComponentName,
        enabled: Boolean
    ) {
        val state = if (enabled) {
            PackageManager.COMPONENT_ENABLED_STATE_ENABLED
        } else {
            PackageManager.COMPONENT_ENABLED_STATE_DISABLED
        }

        packageManager.setComponentEnabledSetting(
            component,
            state,
            PackageManager.DONT_KILL_APP
        )
    }
}
