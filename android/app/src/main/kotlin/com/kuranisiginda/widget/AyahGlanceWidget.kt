package com.kuranisiginda.widget

import android.content.Context
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.glance.GlanceId
import androidx.glance.GlanceModifier
import androidx.glance.appwidget.GlanceAppWidget
import androidx.glance.appwidget.GlanceAppWidgetReceiver
import androidx.glance.appwidget.cornerRadius
import androidx.glance.appwidget.provideContent
import androidx.glance.background
import androidx.glance.layout.*
import androidx.glance.text.FontWeight
import androidx.glance.text.Text
import androidx.glance.text.TextStyle
import androidx.glance.unit.ColorProvider

class AyahGlanceWidget : GlanceAppWidget() {
    override suspend fun provideGlance(context: Context, id: GlanceId) {
        val prefs = context.getSharedPreferences("HomeWidgetPreferences", Context.MODE_PRIVATE)
        val surahName = prefs.getString("surah_name", "Asr") ?: "Asr"
        val ayahNum = prefs.getInt("ayah_number", 3)
        val mealText = prefs.getString(
            "meal_text",
            "Ancak iman edip salih ameller işleyenler, birbirlerine hakkı ve sabrı tavsiye edenler hariç."
        ) ?: ""
        val opacity = prefs.getFloat("glass_opacity", 0.14f)

        provideContent {
            Column(
                modifier = GlanceModifier
                    .fillMaxSize()
                    .cornerRadius(22.dp)
                    .background(Color.White.copy(alpha = opacity))
                    .padding(14.dp)
            ) {
                Text(
                    text = "Günün Ayeti · $surahName $ayahNum",
                    style = TextStyle(color = ColorProvider(Color.White), fontSize = 11.sp, fontWeight = FontWeight.Bold)
                )
                Spacer(modifier = GlanceModifier.height(6.dp))
                Text(
                    text = mealText,
                    style = TextStyle(color = ColorProvider(Color.White), fontSize = 13.sp)
                )
            }
        }
    }
}

class AyahGlanceWidgetReceiver : GlanceAppWidgetReceiver() {
    override val glanceAppWidget: GlanceAppWidget = AyahGlanceWidget()
}
