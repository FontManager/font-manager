/* Family.vala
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

    public class Family : Object {

        public signal void changed ();

        public uint position { get; set; default = 0; }

        public bool inconsistent {
            get {
                bool possibly_sensitive = active;
                if (!possibly_sensitive)
                    return false;
                int installed = 0;
                foreach (var entry in variants)
                    if (entry.active)
                        installed++;
                return (possibly_sensitive && installed < count);
            }
        }

        public bool active {
            get {
                return (get_installation_status() != FileStatus.NOT_INSTALLED);
            }
            set {
                foreach (var entry in variants)
                    Idle.add(() => {
                        entry.active = value;
                        return GLib.Source.REMOVE;
                    });
                notify_property("active");
            }
        }

        public string family { get; set; }
        public string category { get; set; }
        public GenericArray <Font> variants { get; set; }
        public StringSet subsets { get; set; }
        public int count { get { return variants.length; } }
        public int version { get; private set; default = 1; }

        public Family (Json.Object source) {
            family = source.get_string_member("family");
            category = source.get_string_member("category");
            variants = new GenericArray <Font> ();
            subsets = new StringSet();
            var filelist = source.get_object_member("files");
            source.get_array_member("variants").foreach_element((array, index, node) => {
                var entry = node.get_string();
                var variant = new Font(family, entry, filelist.get_string_member(entry), subsets);
                variants.insert((int) index, variant);
                variant.notify["active"].connect(() => {
                    Idle.add_full(GLib.Priority.LOW, () => {
                        notify_property("active");
                        notify_property("inconsistent");
                        return GLib.Source.REMOVE;
                    });
                });
            });
            source.get_array_member("subsets").foreach_element((array, index, node) => {
                subsets.add(node.get_string());
            });
            string [] _version = variants[0].url.split("/");
            version = int.parse(_version[_version.length - 2].replace("v", ""));
        }

        public Font get_default_variant () {
            Font result = variants[0];
            variants.foreach((variant) => {
                if (variant.italic)
                    return;
                if ((Weight) variant.weight == Weight.REGULAR)
                    result = variant;
            });
            return result;
        }

        public string to_stylesheet () {
            var builder = new StringBuilder();
            variants.foreach((variant) => { builder.append(variant.to_font_face_rule()); });
            return builder.str;
        }

        public FileStatus get_installation_status () {
            for (int i = 0; i < variants.length; i++) {
                if (variants[i].active)
                    return FileStatus.INSTALLED;
            }
            return FileStatus.NOT_INSTALLED;
        }

    }

}

#endif /* HAVE_WEBKIT */

