package io.github.deeplinkx.demo

import android.app.Service
import android.content.Intent
import android.os.IBinder
import android.util.Log

class DemoService : Service() {
    override fun onBind(intent: Intent?): IBinder? = null
    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        Log.i("DeeplinkXDemo", "Demo service accepted request")
        stopSelf(startId)
        return START_NOT_STICKY
    }
}
