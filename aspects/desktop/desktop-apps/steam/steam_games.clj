#!/usr/bin/env bb

(require '[babashka.fs :as fs]
         '[clojure.string :as str])

(def home (str (fs/home)))
(def applications-dir (str home "/.local/share/applications"))
(def steam-root (str
                 (or (System/getenv "STEAM_HOME") "/persistent/steam-home")
                 "/.local/share/Steam"))
(def steamapps (str steam-root "/steamapps"))

(def tool-name? #"(?i)^(steam linux runtime.*|proton.*|steamworks common redistributables.*|steamvr.*)$")

(defn get-key [lines k]
  (some (fn [line]
          (when-let [m (re-matches (re-pattern (str "\\s*\"" k "\"\\s+\"(.*)\"\\s*")) line)]
            (second m)))
        lines))

(defn find-logo [appid]
  (let [librarycache (str steam-root "/appcache/librarycache/" appid)
        globs '("logo.png" "library_600x900.jpg" "library_hero.jpg" "header.jpg")]
    (or
     (str (some #(first (fs/glob librarycache (str "**/" %))) globs))
     "steam")))

(defn installed-game [manifest]
  (let [lines (fs/read-all-lines manifest)
        appid (get-key lines "appid")
        name (get-key lines "name")
        icon (find-logo appid)]
    (when (and appid name (not (re-matches tool-name? name)))
      {:appid appid :name name :icon icon})))

(defn desktop-entry [{:keys [appid name icon]}]
  (str/join "\n" ["[Desktop Entry]"
                  "Type=Application"
                  (format "Name=%s" name)
                  (format "Comment=Installed Steam game (%s)" appid)
                  (format "Exec=steam steam://rungameid/%s" appid)
                  (format "Icon=%s" icon)
                  "Terminal=false"
                  "Categories=Game;"
                  "StartupNotify=false"
                  ""]))

(when (fs/directory? steamapps)
  (fs/create-dirs applications-dir)
  (doseq [old (fs/glob applications-dir "steam-game-*.desktop")]
    (fs/delete old))
  (doseq [manifest (fs/glob steamapps "appmanifest_*.acf")
          :let [game (installed-game manifest)]
          :when game]
    (spit (fs/file (fs/path applications-dir (str "steam-game-" (:appid game) ".desktop")))
          (desktop-entry game))))
