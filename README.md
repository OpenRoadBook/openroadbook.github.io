# OpenRoadBook website

The source of <https://openroadbook.com/>. The homepage introduces the OpenRoadBook format. The examples guide pairs printed instructions with their XML. The GPX Itinerary extension has a separate draft.

The Pages workflow publishes the site on pushes to `main` and manual runs. It builds from the reviewed inputs in `drafts/` so an unrelated change in the [specification repository](https://github.com/OpenRoadBook/specification) cannot change the published version. The current snapshot contains the two documents, their included examples and both schemas from specification revision `078b994e35d06dfb803687e6a2f8e108a362b632`.

## Local preview

With Asciidoctor 2.0.23 and Python 3 installed, run the following commands at the repository root.

```sh
sh build.sh drafts
python3 -m http.server 8000 --bind 127.0.0.1 --directory site
```

Open <http://127.0.0.1:8000/>. Edit the homepage and styles in `site/` and the guide template and draft navigation in `spec/`. The build generates the ignored directories under `site/` for the two drafts, examples and schemas.

To preview a new specification revision, pass its checkout to `sh build.sh` in place of `drafts`. For publication, refresh the reviewed inputs and revision above, then check the guide text and illustrations against the new examples.
