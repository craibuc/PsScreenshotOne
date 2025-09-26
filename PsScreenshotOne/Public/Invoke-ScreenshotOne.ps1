<#

.EXAMPLE
Invoke-ScreenshotOne -AccessToken $env:SCREENSHOT_ONE_API_KEY -Url $url -cache -ViewportWidth 600 -ViewportHeight 800

#>
function Invoke-ScreenshotOne {

    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]$AccessToken,

        [Parameter(Mandatory)]
        [string]$Url,

        [ValidateSet("png","jpeg","jpg","webp","gif","jp2","tiff","avif","heif","pdf","html")]
        [string]$Format = "png",

        [ValidateSet("by_format","empty","json")]
        [string]$ResponseType = "json",
        
        [int]$Delay = 10,
        [int]$ViewportWidth,
        [int]$ViewportHeight,

        [switch]$FullPage,
        [switch]$Cache
    )
        
    $Headers = @{
        Accept = "application/json"
    }

    $Body = @{
        access_key = $AccessToken
        url = $Url
        format = $Format
        response_type = $ResponseType
        full_page = $FullPage.IsPresent ? $true : $false
        viewport_width = $ViewportWidth
        viewport_height = $ViewportHeight
        delay = $Delay
        cache = $Cache.IsPresent ? $true : $false
    }
    Write-Debug ($Body | ConvertTo-Json)

    if ($PSCmdlet.ShouldProcess($Url, "Take Screenshot")) {
        $Response = Invoke-WebRequest -Method Post -Uri 'https://api.screenshotone.com/take' -Body ($Body | ConvertTo-Json) -Headers $Headers -ContentType 'application/json'

        if ($Response.Content) {
            $Response.Content | ConvertFrom-Json
        }
    }

}