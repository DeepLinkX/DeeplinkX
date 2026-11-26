package io.github.deeplinkx.demo

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.util.Log

class DemoReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        Log.i("DeeplinkXDemo", "Demo receiver accepted broadcast")
    }
}
