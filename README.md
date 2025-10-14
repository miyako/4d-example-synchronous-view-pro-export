![version](https://img.shields.io/badge/version-20%20R3%2B-E23089)
![platform](https://img.shields.io/static/v1?label=platform&message=mac-intel%20|%20mac-arm%20|%20win-64&color=blue)
[![license](https://img.shields.io/github/license/miyako/4d-example-synchronous-view-pro-export)](LICENSE)

# 4d-example-synchronous-view-pro-export

## feature requirements

* [`VP EXPORT TO BLOB`](https://developer.4d.com/docs/ViewPro/commands/vp-export-to-blob) [20 R3](https://blog.4d.com/4d-view-pro-import-export-documents-in-blob-format/) 
* [`throw`](https://developer.4d.com/docs/commands/throw) [20 R4](https://blog.4d.com/a-new-way-to-handle-errors/) *optional*
  
## points of interest

* deactivate `On Unload` form event
* filter `enter` and `escape` keystrokes (assuming no custom shortcuts in *settings.4dsettings*)
* prevent double execution of export by simple boolean flag
