# monitoreo.ps1
# Ejemplo simple de monitoreo de red

$ips = 1..5 | ForEach-Object { "192.168.1.$_" }
foreach ($ip in $ips) {
    if (Test-Connection -ComputerName $ip -Count 1 -Quiet) {
        Write-Output "$ip está en línea"
    } else {
        Write-Output "$ip está fuera de línea"
    }
}
