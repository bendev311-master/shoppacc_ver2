$ports = 22, 2222, 2022, 22222, 10022, 2288, 2299, 5522, 2082, 2083, 8090, 8888, 2020, 2200, 2202, 65522, 80, 443, 21, 23, 3389, 8443, 3306, 5432, 27017, 9000, 8000, 8080
foreach ($p in $ports) {
    try {
        $tcp = New-Object System.Net.Sockets.TcpClient
        $async = $tcp.BeginConnect("103.229.52.18", $p, $null, $null)
        $wait = $async.AsyncWaitHandle.WaitOne(500, $false)
        if ($wait) {
            Write-Host "Port $p is OPEN!"
        }
        $tcp.Close()
    } catch {}
}
