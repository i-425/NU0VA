package io.mesalabs.unica.nu0va;
import android.app.ActivityManager;
import android.content.*;
import android.database.ContentObserver;
import android.net.Uri;
import android.os.*;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.Slog;
import com.android.server.SystemService;
import java.util.List;
import java.util.concurrent.ConcurrentHashMap;

public final class Nu0vaSpoofManagerService extends SystemService {
    private static final String TAG = "Nu0vaSpoofManager";
    private static final String KEY_KEYBOX = "unica_keybox_data";
    private static final String KEY_TARGET = "unica_trickystore_target";
    private static final String KEY_PATCH = "unica_trickystore_patch";
    private static final String[] KEYS = { KEY_KEYBOX, KEY_TARGET, KEY_PATCH };
    private final ContentResolver mResolver;
    private final ConcurrentHashMap<String, String> mCache = new ConcurrentHashMap<>();
    private volatile boolean mReady = false;

    public Nu0vaSpoofManagerService(Context ctx) {
        super(ctx);
        mResolver = ctx.getContentResolver();
    }
    @Override public void onStart() {
        TrickyStoreService.setConfigSource(new ConfigBridge());
        publishBinderService(Nu0vaSpoofProtocol.SERVICE_NAME, new Nu0vaSpoofService());
        Slog.i(TAG, "Published binder service: " + Nu0vaSpoofProtocol.SERVICE_NAME);
    }
    @Override public void onBootPhase(int phase) {
        if (phase != PHASE_THIRD_PARTY_APPS_CAN_START) return;
        for (String k : KEYS) refreshKey(k);
        mReady = true;
        TrickyStoreService ts = TrickyStoreService.getInstance();
        ts.refreshTargets(); ts.refreshPatchLevel(); ts.refreshKeyBox();
        ContentObserver obs = new ContentObserver(new Handler(Looper.getMainLooper())) {
            @Override public void onChange(boolean self, Uri uri) {
                if (uri == null || uri.getLastPathSegment() == null) return;
                String k = uri.getLastPathSegment();
                refreshKey(k);
                TrickyStoreService s = TrickyStoreService.getInstance();
                if (KEY_KEYBOX.equals(k)) {
                    if (TextUtils.isEmpty(mCache.get(KEY_KEYBOX))) s.getKeyBoxManager().clear();
                    else s.refreshKeyBox();
                    restartGms();
                } else if (KEY_TARGET.equals(k)) { s.refreshTargets(); restartGms(); }
                else if (KEY_PATCH.equals(k)) { s.refreshPatchLevel(); }
            }
        };
        for (String k : KEYS) mResolver.registerContentObserver(Settings.Secure.getUriFor(k), false, obs, UserHandle.USER_ALL);
    }
    private String readSetting(String k) {
        return Settings.Secure.getStringForUser(mResolver, k, UserHandle.USER_SYSTEM);
    }
    private void refreshKey(String k) {
        String v = readSetting(k);
        if (v == null) mCache.remove(k); else mCache.put(k, v);
    }
    private void restartGms() {
        try {
            ActivityManager am = getContext().getSystemService(ActivityManager.class);
            if (am == null) return;
            am.forceStopPackageAsUser("com.android.vending", UserHandle.USER_SYSTEM);
            List<ActivityManager.RunningAppProcessInfo> ps = am.getRunningAppProcesses();
            if (ps == null) return;
            for (ActivityManager.RunningAppProcessInfo p : ps) {
                if ("com.google.android.gms.unstable".equals(p.processName)) android.os.Process.killProcess(p.pid);
            }
        } catch (Throwable t) { Slog.w(TAG, "restartGms failed", t); }
    }
    private final class ConfigBridge implements TrickyStoreService.ConfigSource {
        @Override public String getTargets() {
            String v = mReady ? mCache.get(KEY_TARGET) : readSetting(KEY_TARGET);
            return v != null ? v : TrickyStoreService.DEFAULT_TARGET_LIST;
        }
        @Override public String getKeyBox() { return mReady ? mCache.get(KEY_KEYBOX) : readSetting(KEY_KEYBOX); }
        @Override public String getPatchLevels() { return mReady ? mCache.get(KEY_PATCH) : readSetting(KEY_PATCH); }
    }
}
