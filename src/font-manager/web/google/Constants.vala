/* Costants.vala
 *
 * Copyright (C) 2020-2026 Jerry Casiano
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.
 *
 * If not, see <http://www.gnu.org/licenses/gpl-3.0.txt>.
*/

#if HAVE_WEBKIT

namespace FontManager.GoogleFonts {

    const string API_KEY = "QUl6YVN5QTlpUmZqMFlYc184RGhJR1Q1YzNGRDBWNmtSQWV5cFA4";
    const string GET = "GET";
    const string GOOGLE_FONTS_API = "https://www.googleapis.com/webfonts/v1/webfonts?key=%s&sort=%s";
    const string SORT_OPTIONS [5] = { "alpha", "date", "popularity", "style", "trending" };

    const string FONT_FACE = """
                @font-face {
                    font-family: '%s';
                    font-style: %s;
                    font-weight: %i;
                    src: local('%s'), local('%s'), url(%s) format('truetype');
                }
    """;

    const string HEADER = """
    <html dir="%s">
        <head>
            <style>
                body,
                textarea {
                    color: %s;
                    background-color: %s;
                }

                textarea {
                    width: 95%;
                    height: 95%;
                    resize: none;
                    wrap: soft;
                    -webkit-box-sizing: border-box;
                }

                .aligned {
                    text-align: %s;
                }

                .padded {
                    padding: 64px;
                }

                .bodyText {
                    margin: 12px 8px 12px 8px;
                    text-align: justify;
                }

                .previewText {
                    font-size: %.0lfpx;
                    font-family: %s, adobe-notdef;
                    font-style: %s;
                    font-weight: %i;
                }

                .noWrap {
                    overflow: visible;
                    white-space: nowrap;
                    display: block;
                    width: 100%;
                }

                %s

                @font-face {
                    font-family: 'adobe-notdef';
                    src:
                        url('https://github.com/adobe-fonts/adobe-notdef/blob/master/AND-Regular.ttf?raw=true') format('truetype');
                }
            </style>
        </head>
        <script>
            function onInput() {
                document.title = document.getElementById("textArea").value;
            }
        </script>
        <body oncontextmenu="return false;">
            <div>
    """;

    const string WATERFALL_ROW = """
                <p id="%.0lf" class="noWrap">
                    <span style="font-family: monospace;font-size: 10px;">%s</span>
                    <span class="previewText" style="font-size:%.0lfpx;">%s</span>
                </p>
    """;

    const string BODY_TEXT = """
                <p class="bodyText">
                    <span class="previewText">%s</span>
                </p>
    """;

    const string ACTIVE_PREVIEW = """
                <div class="aligned">
                    <div class="padded">
                        <p class="previewText" style="white-space: pre-line;">%s</p>
                    </div>
                </div>
    """;

    const string DEFAULT_ACTIVE_TEXT = """
    The quick brown fox jumps over the lazy dog.
    ABCDEFGHIJKLMNOPQRSTUVWXYZ
    abcdefghijklmnopqrstuvwxyz
    1234567890.:,;(*!?')
    """;

    const string FOOTER = """
            </div>
        </body>
    </html>
    """;

    public enum FileStatus {
        NOT_INSTALLED,
        INSTALLED,
        REQUIRES_UPDATE;
    }

    public enum Weight {

        THIN = 100,
        EXTRA_LIGHT = 200,
        LIGHT = 300,
        REGULAR = 400,
        MEDIUM = 500,
        SEMI_BOLD = 600,
        BOLD = 700,
        EXTRA_BOLD = 800,
        BLACK = 900;

        public string to_string () {
            switch (this) {
                case THIN:
                    return "Thin";
                case EXTRA_LIGHT:
                    return "ExtraLight";
                case LIGHT:
                    return "Light";
                case REGULAR:
                    return "Regular";
                case MEDIUM:
                    return "Medium";
                case SEMI_BOLD:
                    return "SemiBold";
                case BOLD:
                    return "Bold";
                case EXTRA_BOLD:
                    return "ExtraBold";
                case BLACK:
                    return "Black";
                default:
                    assert_not_reached();
            }
        }

        public string to_translatable_string () {
            switch (this) {
                case THIN:
                    return _("Thin");
                case EXTRA_LIGHT:
                    return _("ExtraLight");
                case LIGHT:
                    return _("Light");
                case REGULAR:
                    return _("Regular");
                case MEDIUM:
                    return _("Medium");
                case SEMI_BOLD:
                    return _("SemiBold");
                case BOLD:
                    return _("Bold");
                case EXTRA_BOLD:
                    return _("ExtraBold");
                case BLACK:
                    return _("Black");
                default:
                    assert_not_reached();
            }
        }

    }

}

#endif /* HAVE_WEBKIT */

