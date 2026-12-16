
package com.example.ordary

import android.content.ComponentName
import android.content.pm.PackageManager
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    companion object {
        private const val CHANNEL =
            "com.example.ordary/seasonal_icon"

        private const val ICON_DEFAULT = "default"
        private const val ICON_HAPPY_NEW_YEAR = "happy_new_year"

        private const val ALIAS_DEFAULT =
            "com.example.ordary.MainActivityDefault"

        private const val ALIAS_HAPPY_NEW_YEAR =
            "com.example.ordary.MainActivityHappyNewYear"
    }

    private var launchingComponent: ComponentName? = null
    private var activeTargetIconKey: String? = null
    private val pendingDisableAliases = mutableSetOf<ComponentName>()

    override fun onCreate(savedInstanceState: Bundle?) {
        launchingComponent = intent?.component
        super.onCreate(savedInstanceState)
    }

    override fun onNewIntent(intent: android.content.Intent) {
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
                        val changed = applyAppIcon(requestedKey)
                        result.success(changed)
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

    private fun getCurrentIconKey(): String {
        activeTargetIconKey?.let { return it }

        val newYearComponent =
            ComponentName(this, ALIAS_HAPPY_NEW_YEAR)

        return if (
            isAliasEnabled(newYearComponent, false)
        ) {
            ICON_HAPPY_NEW_YEAR
        } else {
            ICON_DEFAULT
        }
    }

    private fun applyAppIcon(rawKey: String): Boolean {

        val targetKey =
            if (rawKey == ICON_HAPPY_NEW_YEAR) {
                ICON_HAPPY_NEW_YEAR
            } else {
                ICON_DEFAULT
            }

        val aliases = listOf(
            Triple(
                ICON_DEFAULT,
                ComponentName(this, ALIAS_DEFAULT),
                true
            ),
            Triple(
                ICON_HAPPY_NEW_YEAR,
                ComponentName(this, ALIAS_HAPPY_NEW_YEAR),
                false
            )
        )

        val targetEntry = aliases.first {
            it.first == targetKey
        }

        pendingDisableAliases.remove(targetEntry.second)

        val alreadySynced = aliases.all { (key, component, defaultEnabled) ->
            isAliasEnabled(component, defaultEnabled) ==
                    (key == targetKey)
        }

        if (alreadySynced && pendingDisableAliases.isEmpty()) {
            activeTargetIconKey = targetKey
            return false
        }

        // Enable the target before disabling the previous alias.
        if (!isAliasEnabled(targetEntry.second, targetEntry.third)) {
            setAliasState(targetEntry.second, true)
        }

        // Defer disabling the launcher component currently running.
        for ((key, component, defaultEnabled) in aliases) {

            if (key == targetKey) continue

            if (!isAliasEnabled(component, defaultEnabled)) continue

            if (component == launchingComponent) {
                pendingDisableAliases.add(component)
            } else {
                setAliasState(component, false)
            }
        }

        activeTargetIconKey = targetKey
        return true
    }

    private fun flushPendingAliasDisables() {
        if (pendingDisableAliases.isEmpty()) return

        val iterator = pendingDisableAliases.iterator()

        while (iterator.hasNext()) {
            val component = iterator.next()

            setAliasState(component, false)
            iterator.remove()
        }
    }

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
