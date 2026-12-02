$cache_path_old = "\AppData\Roaming\Microsoft\Teams"
$cache_path_new = "\AppData\local\Packages\MSTeams_8wekyb3d8bbwe\LocalCache\Microsoft\MSTeams"

$users = Get-ChildItem "C:\Users\"

foreach($user in $users) {
    $cache_old = "C:\Users\" + $user.Name + $cache_path_old
    $cache_new = "C:\Users\" + $user.Name + $cache_path_new
    Remove-Item $cache_old -Recurse
    Remove-Item $cache_new -Recurse
}
