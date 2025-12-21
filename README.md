# Moodle Resource Downloader

Download resources from Moodle courses given a CSV file in the format

```csv
https://MOODLE_DOMAIN.TLD/mod/resource/view.php?id=
32321,Name_to_save_the_resource_as
32322,Name_to_save_the_resource_as
```

> [!NOTE]
> Avoid spaces and extensions in resource names, since they
> are going to be added by the script based on the resource's
> file name.

## Usage

- Login into Moodle
- Open DevTools
- Navigate to the page of the course whose resources you want to download
- Paste contents of [./scrape\_resources.js](./scrape_resources.js)
and press <kbd>Enter</kbd>
- Copy console output and paste it into a file named `resources.csv`
- Copy value of `Cookie` header from previous requests in network tab
- Finally run

   ```shell
   ./moodle_downloader.sh MOODLE_COOKIE
   ```

   replacing `MOODLE_COOKIE` with the cookie you got in the previous step
