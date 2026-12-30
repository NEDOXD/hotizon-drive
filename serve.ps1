$l = New-Object Net.HttpListener; $l.Prefixes.Add("http://localhost:8123/"); $l.Start()
Write-Host "Game running. Keep this window open."; Start-Process "http://localhost:8123/"
while ($l.IsListening) {
  $c = $l.GetContext()
  try {
    $name = $c.Request.Url.AbsolutePath.TrimStart('/'); if ($name -eq '') { $name = 'index.html' }
    if ($name -eq 'index.html' -or (($name -like '*.glb') -and ($name -notmatch '[\\/:]') -and (Test-Path -LiteralPath (Join-Path $PSScriptRoot $name)))) {
      $b = [IO.File]::ReadAllBytes((Join-Path $PSScriptRoot $name))
      if ($name -eq 'index.html') { $c.Response.ContentType = 'text/html; charset=utf-8' }
      $c.Response.OutputStream.Write($b, 0, $b.Length)
    } else { $c.Response.StatusCode = 404 }
    $c.Response.Close()
  } catch {}
}
