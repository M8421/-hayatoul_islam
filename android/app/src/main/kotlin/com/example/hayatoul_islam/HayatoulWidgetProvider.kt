package com.example.hayatoul_islam

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetProvider

class HayatoulWidgetProvider : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        appWidgetIds.forEach { widgetId ->
            val views = RemoteViews(context.packageName, R.layout.hayatoul_widget).apply {
                setTextViewText(R.id.widget_title, "Hayatoul Islam - Ayorou")
                setTextViewText(R.id.date_greg, widgetData.getString("date_greg", "Date Gregorien"))
                setTextViewText(R.id.date_hijri, widgetData.getString("date_hijri", "Date Hijri"))
                setTextViewText(R.id.prochaine_priere, widgetData.getString("prochaine_priere", "Prochaine priere"))
            }
            appWidgetManager.updateAppWidget(widgetId, views)
        }
    }
}
