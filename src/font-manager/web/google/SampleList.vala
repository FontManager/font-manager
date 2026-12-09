/* SampleList.vala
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

    public class Sample : Object {

        public string label { get; set; }
        public string name { get; set; }
        public string sample { get; set; }

        public Sample (string lang) {
            // TRANSLATORS : The replacement character here refers to a language name.
            label = _("No sample for %s available").printf(lang);
            name = "unknown";
            sample = _("Please file an issue requesting an update to available samples.");
            foreach (var entry in Languages) {
                if (entry.name != lang)
                    continue;
                label = dgettext(null, entry.label);
                name = entry.name;
                sample = entry.sample;
                break;
            }
        }

    }

    public class SampleModel : Object, ListModel {

        public StringSet? items { get; set; }

        uint n_items = 0;

        construct {
            notify["items"].connect_after(() => {
                items_changed(0, n_items, get_n_items());
                n_items = get_n_items();
            });
        }

        public Type get_item_type () {
            return typeof(Sample);
        }

        public uint get_n_items () {
            return items != null ? items.size : 0;
        }

        public Object? get_item (uint position) {
            return new Sample(items[position]);
        }

    }

    [GtkTemplate (ui = "/com/github/FontManager/FontManager/web/google/ui/google-fonts-sample-row.ui")]
    public class SampleRow : Gtk.Box {

        [GtkChild] public unowned Gtk.Label label { get; }
        [GtkChild] public unowned Gtk.Inscription sample { get; }

        public static SampleRow from_item (Object item) {
            var row = new SampleRow();
            var sample = (Sample) item;
            row.label.set_label(dgettext(null, sample.label));
            string sample_markup = Markup.escape_text(sample.sample);
            row.sample.set_markup(@"<small>$sample_markup</small>");
            return row;
        }

    }

    [GtkTemplate (ui = "/com/github/FontManager/FontManager/web/google/ui/google-fonts-sample-list.ui")]
    public class SampleList : Gtk.Popover {

        public signal void row_selected (string sample);

        public StringSet items { get; set; }

        public SampleModel model { get; private set; }

        [GtkChild] unowned Gtk.ListBox sample_list;

        construct {
            sample_list.set_selection_mode(Gtk.SelectionMode.NONE);
            widget_set_name(this, "FontManagerGoogleFontsSampleList");
            model = new SampleModel();
            sample_list.bind_model(model, SampleRow.from_item);
            BindingFlags flags = BindingFlags.BIDIRECTIONAL | BindingFlags.SYNC_CREATE;
            bind_property("items", model, "items", flags);
        }

        [GtkCallback]
        void on_row_activated (Gtk.ListBox list, Gtk.ListBoxRow row) {
            if (row == null)
                return;
            uint position = row.get_index();
            var item = (Sample) model.get_item(position);
            row_selected(item.sample);
            popdown();
            return;
        }

        public void unselect_all () {
            sample_list.unselect_all();
            return;
        }

    }

}

#endif /* HAVE_WEBKIT */

