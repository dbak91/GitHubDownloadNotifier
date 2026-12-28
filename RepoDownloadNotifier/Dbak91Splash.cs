using Android.App;
using Android.Views;

namespace RepoDownloadNotifier;

internal static class Dbak91Splash
{
    private static int OriginalTheme(Activity activity) =>
        global::RepoDownloadNotifier.Resource.Style.dbak91_original_theme;

    public static void RestoreTheme(Activity activity)
    {
        activity.SetTheme(OriginalTheme(activity));
    }

    public static void RestoreBackground(Activity activity)
    {
        var context = new ContextThemeWrapper(activity.ApplicationContext!, OriginalTheme(activity));
        using var attributes = context.ObtainStyledAttributes(new[] { global::Android.Resource.Attribute.WindowBackground });
        activity.Window?.SetBackgroundDrawable(attributes.GetDrawable(0));
        attributes.Recycle();
    }
}
