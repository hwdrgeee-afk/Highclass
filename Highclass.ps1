#Requires -RunAsAdministrator
<#
    HIGH CLASS - Minimal Edition
    WPF UI / Rounded Corners / Soft Minimal Theme / Low Input Lag Tuner
#>

if (-NOT ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Start-Process powershell -ArgumentList "-sta -NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    exit
}
if ([System.Threading.Thread]::CurrentThread.GetApartmentState() -ne 'STA') {
    Start-Process powershell -ArgumentList "-sta -NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    exit
}

Add-Type -AssemblyName PresentationFramework
Add-Type -AssemblyName PresentationCore
Add-Type -AssemblyName WindowsBase

$ValidKey = "Fade"


# ===================== XAML (minimal, rounded, soft) =====================
[xml]$xaml = @"
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="High Class" Height="640" Width="900"
        WindowStartupLocation="CenterScreen"
        WindowStyle="None" AllowsTransparency="True" Background="Transparent"
        ResizeMode="NoResize">
    <Border CornerRadius="22" Background="#141319" BorderBrush="#2A2833" BorderThickness="1">
        <Border.Effect>
            <DropShadowEffect BlurRadius="30" ShadowDepth="0" Color="#000000" Opacity="0.5"/>
        </Border.Effect>
        <Grid>
            <Grid.RowDefinitions>
                <RowDefinition Height="56"/>
                <RowDefinition Height="*"/>
            </Grid.RowDefinitions>

            <!-- Title bar -->
            <Grid x:Name="TitleBar" Grid.Row="0" Background="Transparent">
                <TextBlock Text="HIGH CLASS" FontFamily="Segoe UI Semibold" FontSize="16"
                           Foreground="#E8E6F0" VerticalAlignment="Center" Margin="24,0,0,0"/>
                <Button x:Name="BtnClose" Content="✕" Width="36" Height="36" HorizontalAlignment="Right"
                        Margin="0,0,14,0" Background="Transparent" Foreground="#9A97A8" BorderThickness="0"
                        FontSize="14" Cursor="Hand"/>
            </Grid>

            <!-- ================= LOGIN VIEW ================= -->
            <Grid x:Name="LoginView" Grid.Row="1">
                <StackPanel VerticalAlignment="Center" HorizontalAlignment="Center" Width="320">
                    <Border CornerRadius="18" Background="#1B1A22" Padding="28">
                        <StackPanel>
                            <TextBlock Text="Welcome" FontFamily="Segoe UI Semibold" FontSize="22"
                                       Foreground="#F0EEF6" HorizontalAlignment="Center"/>
                            <TextBlock Text="Optimize Pc for fiveM.exe" FontFamily="Segoe UI" FontSize="12"
                                       Foreground="#8B87A0" HorizontalAlignment="Center" Margin="0,4,0,26"/>
                            <Border CornerRadius="12" Background="#232130" Padding="2">
                                <PasswordBox x:Name="TxtKey" Background="Transparent" Foreground="#F0EEF6"
                                             BorderThickness="0" FontSize="14" Padding="12,10" CaretBrush="#B36AFF"/>
                            </Border>
                            <TextBlock x:Name="LblError" Text="" Foreground="#FF7A85" FontSize="11"
                                       Margin="4,8,0,0" HorizontalAlignment="Left"/>
                            <Button x:Name="BtnUnlock" Content="Unlock" Margin="0,18,0,0" Height="42"
                                    FontFamily="Segoe UI Semibold" FontSize="13" Cursor="Hand" BorderThickness="0">
                                <Button.Resources>
                                    <Style TargetType="Border">
                                        <Setter Property="CornerRadius" Value="12"/>
                                    </Style>
                                </Button.Resources>
                                <Button.Background>
                                    <LinearGradientBrush StartPoint="0,0" EndPoint="1,0">
                                        <GradientStop Color="#8A4FFF" Offset="0"/>
                                        <GradientStop Color="#5B8CFF" Offset="1"/>
                                    </LinearGradientBrush>
                                </Button.Background>
                                <Button.Foreground>White</Button.Foreground>
                            </Button>
                        </StackPanel>
                    </Border>
                </StackPanel>
            </Grid>

            <!-- ================= MAIN VIEW ================= -->
            <Grid x:Name="MainView" Grid.Row="1" Visibility="Collapsed" Margin="24,0,24,20">
                <Grid.ColumnDefinitions>
                    <ColumnDefinition Width="300"/>
                    <ColumnDefinition Width="16"/>
                    <ColumnDefinition Width="*"/>
                </Grid.ColumnDefinitions>

                <!-- Left: tweak list -->
                <Border Grid.Column="0" CornerRadius="18" Background="#1B1A22" Padding="18">
                    <DockPanel>
                        <TextBlock DockPanel.Dock="Top" Text="Tweaks" FontFamily="Segoe UI Semibold"
                                   FontSize="15" Foreground="#F0EEF6" Margin="0,0,0,12"/>
                        <StackPanel DockPanel.Dock="Bottom" Margin="0,12,0,0">
                            <Button x:Name="BtnApply" Content="Apply Selected" Height="42" BorderThickness="0"
                                    FontFamily="Segoe UI Semibold" FontSize="13" Cursor="Hand" Margin="0,0,0,8">
                                <Button.Background>
                                    <LinearGradientBrush StartPoint="0,0" EndPoint="1,0">
                                        <GradientStop Color="#8A4FFF" Offset="0"/>
                                        <GradientStop Color="#5B8CFF" Offset="1"/>
                                    </LinearGradientBrush>
                                </Button.Background>
                                <Button.Foreground>White</Button.Foreground>
                            </Button>
                            <Button x:Name="BtnRestart" Content="Restart PC" Height="38" Background="#2A2130"
                                    Foreground="#FF9AA5" BorderThickness="0" FontFamily="Segoe UI" FontSize="12" Cursor="Hand"/>
                        </StackPanel>
                        <ScrollViewer VerticalScrollBarVisibility="Auto">
                            <ItemsControl x:Name="TweakList">
                                <ItemsControl.ItemTemplate>
                                    <DataTemplate>
                                        <Border CornerRadius="10" Background="#211F2A" Margin="0,0,0,8" Padding="10,9">
                                            <CheckBox Content="{Binding}" IsChecked="True" Foreground="#D8D6E4"
                                                      FontFamily="Segoe UI" FontSize="12.5"/>
                                        </Border>
                                    </DataTemplate>
                                </ItemsControl.ItemTemplate>
                            </ItemsControl>
                        </ScrollViewer>
                    </DockPanel>
                </Border>

                <!-- Right: log -->
                <Border Grid.Column="2" CornerRadius="18" Background="#1B1A22" Padding="18">
                    <DockPanel>
                        <TextBlock DockPanel.Dock="Top" Text="Activity" FontFamily="Segoe UI Semibold"
                                   FontSize="15" Foreground="#F0EEF6" Margin="0,0,0,12"/>
                        <TextBlock DockPanel.Dock="Bottom" x:Name="LblStatus" Text="Ready."
                                   Foreground="#8B87A0" FontSize="11.5" Margin="0,12,0,0"/>
                        <Border CornerRadius="12" Background="#0F0E14" Padding="14">
                            <ScrollViewer x:Name="LogScroll" VerticalScrollBarVisibility="Auto">
                                <TextBlock x:Name="LogText" FontFamily="Cascadia Mono" FontSize="11.5"
                                           Foreground="#8FE3A0" TextWrapping="Wrap"/>
                            </ScrollViewer>
                        </Border>
                    </DockPanel>
                </Border>
            </Grid>
        </Grid>
    </Border>
</Window>
"@

$reader = New-Object System.Xml.XmlNodeReader $xaml
$window = [Windows.Markup.XamlReader]::Load($reader)

$TitleBar   = $window.FindName("TitleBar")
$BtnClose   = $window.FindName("BtnClose")
$LoginView  = $window.FindName("LoginView")
$MainView   = $window.FindName("MainView")
$TxtKey     = $window.FindName("TxtKey")
$LblError   = $window.FindName("LblError")
$BtnUnlock  = $window.FindName("BtnUnlock")
$TweakList  = $window.FindName("TweakList")
$BtnApply   = $window.FindName("BtnApply")
$BtnRestart = $window.FindName("BtnRestart")
$LogText    = $window.FindName("LogText")
$LogScroll  = $window.FindName("LogScroll")
$LblStatus  = $window.FindName("LblStatus")

$TitleBar.Add_MouseLeftButtonDown({ $window.DragMove() })
$BtnClose.Add_Click({ $window.Close() })

$items = @(
    "System Restore Point",
    "Power Plan (custom for fiveM.exe)",
    "GPU Hardware ",
    "GPU Render",
    "Win32PrioritySeparation ",
    "Game Priority",
    "Disable Game Bar",
    "Mouse Keyboard setting (!!!)",
    "Disable Mouse Acceleration",
    "Desktop Responsiveness",
    "CPU Security/Perf",
    " Timer Resolution",
    "Services optimization",
    "Restrict Background Apps",
    "Aggressive Network Tweaks",
    "Visual Effects custom Mode",
    "Clean Temp Files"
)
$TweakList.ItemsSource = $items

function Get-CheckBoxes {
    $boxes = @()
    for ($i=0; $i -lt $TweakList.Items.Count; $i++) {
        $container = $TweakList.ItemContainerGenerator.ContainerFromIndex($i)
        if ($container) {
            $cb = [System.Windows.Media.VisualTreeHelper]::GetChild(([System.Windows.Media.VisualTreeHelper]::GetChild($container,0)),0)
            $boxes += $cb
        }
    }
    return $boxes
}

function Log($text, $hexColor) {
    $run = New-Object System.Windows.Documents.Run
    $LogText.Inlines.Add("`n")
    $brush = [System.Windows.Media.BrushConverter]::new().ConvertFromString($hexColor)
    $tb = New-Object System.Windows.Documents.Run($text)
    $tb.Foreground = $brush
    $LogText.Inlines.Add($tb)
    $window.Dispatcher.Invoke([action]{ $LogScroll.ScrollToEnd() }, [System.Windows.Threading.DispatcherPriority]::Background)
}

$GREEN="#8FE3A0"; $CYAN="#7FD4FF"; $YELLOW="#FFD87F"; $RED="#FF8B93"

# ===================== TWEAK FUNCTIONS =====================
function Do-RestorePoint {
    Log "[*] Creating System Restore Point..." $CYAN
    try {
        Enable-ComputerRestore -Drive "$env:SystemDrive\" -ErrorAction SilentlyContinue
        Checkpoint-Computer -Description "HighClass-BeforeTweak" -RestorePointType "MODIFY_SETTINGS" -ErrorAction Stop
        Log "    OK: Restore point created" $GREEN
    } catch { Log "    SKIP: Restore point not created (may exist already today)" $YELLOW }
}
function Do-PowerPlanFade {
    Log "[*] Creating custom power plan 'Fade Ultimate'..." $CYAN
    try {
        $PlanName = "Fade Ultimate"
        $existingLines = powercfg /list
        foreach ($line in $existingLines) {
            if ($line -match $PlanName -and $line -match "([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12})") {
                powercfg /delete $Matches[1] 2>$null
            }
        }
        $rawOut = powercfg /duplicatescheme SCHEME_MIN 2>&1
        $newGuid = $null
        foreach ($line in $rawOut) {
            if ($line -match "([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12})") { $newGuid = $Matches[1]; break }
        }
        if (-not $newGuid) { Log "    FAIL: Could not get plan GUID" $RED; return }

        powercfg /changename $newGuid "$PlanName" "Full CPU + Network Performance by Fade" | Out-Null
        Log "    OK: Plan '$PlanName' created" $GREEN

        $cpuAliases = @("PROCTHROTTLEMIN","PROCTHROTTLEMAX","PERFBOOSTMODE","PERFBOOSTPOL")
        $cpuValues  = @(5,100,2,100)
        for ($i=0; $i -lt $cpuAliases.Count; $i++) {
            powercfg /setacvalueindex $newGuid SUB_PROCESSOR $cpuAliases[$i] $cpuValues[$i] 2>$null | Out-Null
            powercfg /setdcvalueindex $newGuid SUB_PROCESSOR $cpuAliases[$i] $cpuValues[$i] 2>$null | Out-Null
        }
        Log "    OK: CPU boost/throttle tuned" $GREEN

        $r = powercfg /setacvalueindex $newGuid SUB_PROCESSOR CPMINCORES 100 2>&1
        if ($r -match "Invalid") {
            $cpPath = "HKLM:\SYSTEM\CurrentControlSet\Control\Power\PowerSettings\54533251-82be-4824-96c1-47b60b740d00\0cc5b647-c1df-4637-891a-dec35c318583"
            if (Test-Path $cpPath) { Set-ItemProperty -Path $cpPath -Name "ValueMin" -Value 100 -ErrorAction SilentlyContinue }
        } else { powercfg /setdcvalueindex $newGuid SUB_PROCESSOR CPMINCORES 100 2>$null | Out-Null }
        Log "    OK: CPU core parking disabled" $GREEN

        powercfg /setacvalueindex $newGuid SUB_SLEEP STANDBYIDLE 0 2>$null | Out-Null
        powercfg /setacvalueindex $newGuid SUB_SLEEP HIBERNATEIDLE 0 2>$null | Out-Null
        powercfg /setacvalueindex $newGuid SUB_VIDEO VIDEOIDLE 0 2>$null | Out-Null
        Log "    OK: Sleep/Hibernate/Display timeout disabled" $GREEN

        powercfg /setacvalueindex $newGuid SUB_PCIEXPRESS ASPM 0 2>$null | Out-Null
        powercfg /setdcvalueindex $newGuid SUB_PCIEXPRESS ASPM 0 2>$null | Out-Null
        powercfg /setacvalueindex $newGuid 2a737441-1930-4402-8d77-b2bebba308a3 48e6b7a6-50f5-4782-a5d4-53bb8f07e226 0 2>$null | Out-Null
        powercfg /setdcvalueindex $newGuid 2a737441-1930-4402-8d77-b2bebba308a3 48e6b7a6-50f5-4782-a5d4-53bb8f07e226 0 2>$null | Out-Null
        Log "    OK: PCI-E ASPM + USB Selective Suspend disabled" $GREEN

        powercfg /setactive $newGuid 2>$null | Out-Null
        Log "    OK: 'Fade Ultimate' plan activated" $GREEN
    } catch { Log "    FAIL: Power plan setup incomplete" $RED }
}
function Do-GPUScheduling {
    Log "[*] Enabling GPU Hardware-Accelerated Scheduling..." $CYAN
    try {
        Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" -Name "HwSchMode" -Value 2 -Type DWord -Force
        Log "    OK: HAGS enabled (needs restart)" $GREEN
    } catch { Log "    FAIL: HAGS not applied" $RED }
}
function Do-Win32Priority {
    Log "[*] Setting Win32PrioritySeparation = 0x26..." $CYAN
    try {
        Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\PriorityControl" -Name "Win32PrioritySeparation" -Value 0x26 -Type DWord -Force
        Log "    OK: Foreground CPU quantum boosted" $GREEN
    } catch { Log "    FAIL: Not applied" $RED }
}
function Do-GamePriority {
    Log "[*] Boosting Game Task Priority..." $CYAN
    try {
        $path = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile"
        Set-ItemProperty -Path $path -Name "SystemResponsiveness" -Value 0 -Type DWord -Force
        Set-ItemProperty -Path $path -Name "NetworkThrottlingIndex" -Value 0xffffffff -Type DWord -Force
        $gp = "$path\Tasks\Games"
        if (!(Test-Path $gp)) { New-Item -Path $gp -Force | Out-Null }
        Set-ItemProperty -Path $gp -Name "GPU Priority" -Value 8 -Type DWord -Force
        Set-ItemProperty -Path $gp -Name "Priority" -Value 6 -Type DWord -Force
        Set-ItemProperty -Path $gp -Name "Scheduling Category" -Value "High" -Type String -Force
        Set-ItemProperty -Path $gp -Name "SFIO Priority" -Value "High" -Type String -Force
        Log "    OK: Game priority maxed" $GREEN
    } catch { Log "    FAIL: Not applied" $RED }
}
function Do-GPURenderAhead {
    Log "[*] Setting GPU Render Ahead Limit = 0..." $CYAN
    try {
        Set-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" -Name "GPURenderAheadLimit" -Value 0 -Type DWord -Force
        New-Item -Path "HKCU:\Software\Microsoft\Avalon.Graphics" -Force | Out-Null
        Set-ItemProperty -Path "HKCU:\Software\Microsoft\Avalon.Graphics" -Name "GPURenderAheadLimit" -Value 0 -Type DWord -Force
        Log "    OK: GPU render queue depth minimized (less input lag)" $GREEN
    } catch { Log "    FAIL: Not applied" $RED }
}

function Do-InputQueue {
    Log "[*] Boosting keyboard/mouse data queue..." $CYAN
    try {
        Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\services\kbdclass\Parameters" -Name "KeyboardDataQueueSize" -Value 10 -Type DWord -Force
        Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Services\mouclass\Parameters" -Name "MouseDataQueueSize" -Value 16 -Type DWord -Force
        Log "    OK: Keyboard/Mouse queue size tuned" $GREEN
    } catch { Log "    FAIL: Not applied" $RED }
}

function Do-MouseAcceleration {
    Log "[*] Disabling Mouse Acceleration (Enhance Pointer Precision)..." $CYAN
    try {
        $p = "HKCU:\Control Panel\Mouse"
        Set-ItemProperty -Path $p -Name "MouseSpeed" -Value "0" -Force
        Set-ItemProperty -Path $p -Name "MouseThreshold1" -Value "0" -Force
        Set-ItemProperty -Path $p -Name "MouseThreshold2" -Value "0" -Force
        $xCurve = [byte[]](0,0,0,0,0,0,0,0,0xc0,0xcc,0x0c,0,0,0,0,0,0x80,0x99,0x19,0,0,0,0,0,0x40,0x66,0x26,0,0,0,0,0,0,0x33,0x33,0,0,0,0,0)
        $yCurve = [byte[]](0,0,0,0,0,0,0,0,0,0,0x38,0,0,0,0,0,0,0,0x70,0,0,0,0,0,0,0,0xa8,0,0,0,0,0,0,0,0xe0,0,0,0,0,0)
        Set-ItemProperty -Path $p -Name "SmoothMouseXCurve" -Value $xCurve -Type Binary -Force
        Set-ItemProperty -Path $p -Name "SmoothMouseYCurve" -Value $yCurve -Type Binary -Force
        Log "    OK: Mouse acceleration disabled (1:1 raw input curve)" $GREEN
    } catch { Log "    FAIL: Not applied" $RED }
}

function Do-DesktopResponsiveness {
    Log "[*] Applying Desktop Responsiveness tweaks..." $CYAN
    try {
        $p = "HKCU:\Control Panel\Desktop"
        Set-ItemProperty -Path $p -Name "AutoEndTasks" -Value "1" -Force
        Set-ItemProperty -Path $p -Name "HungAppTimeout" -Value "1000" -Force
        Set-ItemProperty -Path $p -Name "MenuShowDelay" -Value "0" -Force
        Set-ItemProperty -Path $p -Name "WaitToKillAppTimeout" -Value "2000" -Force
        Set-ItemProperty -Path $p -Name "LowLevelHooksTimeout" -Value "1000" -Force
        Set-ItemProperty -Path $p -Name "DisableProcessWindowsGhosting" -Value "1" -Force
        Set-ItemProperty -Path $p -Name "ForegroundAutoRefresh" -Value "1" -Force
        Set-ItemProperty -Path $p -Name "MaxWaitForInputIdle" -Value "1" -Force
        Log "    OK: Desktop responsiveness tuned" $GREEN
    } catch { Log "    FAIL: Not applied" $RED }
}

function Do-DisableTSX {
    Log "[*] Applying CPU kernel tweak (DisableTSX)..." $CYAN
    try {
        Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" -Name "DisableTsx" -Value 1 -Type DWord -Force
        Log "    OK: TSX disabled (safe on Intel/AMD, security + stability related)" $GREEN
    } catch { Log "    FAIL: Not applied" $RED }
}

function Do-KernelTimer {
    Log "[*] Tuning kernel timer resolution (safe subset only)..." $CYAN
    try {
        $p = "HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\kernel"
        Set-ItemProperty -Path $p -Name "DistributeTimers" -Value 1 -Type DWord -Force
        Set-ItemProperty -Path $p -Name "GlobalTimerResolutionRequests" -Value 1 -Type DWord -Force
        Set-ItemProperty -Path $p -Name "ThreadDpcEnable" -Value 1 -Type DWord -Force
        Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager" -Name "AlpcWakePolicy" -Value 1 -Type DWord -Force
        Log "    OK: Timer resolution tuned (DPC Watchdog left untouched for stability)" $GREEN
    } catch { Log "    FAIL: Not applied" $RED }
}

function Do-DisableGameDVR {
    Log "[*] Disabling Xbox Game Bar / Game DVR..." $CYAN
    try {
        Set-ItemProperty -Path "HKCU:\System\GameConfigStore" -Name "GameDVR_Enabled" -Value 0 -Type DWord -Force
        New-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\GameDVR" -Force | Out-Null
        Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\GameDVR" -Name "AllowGameDVR" -Value 0 -Type DWord -Force
        Log "    OK: Game DVR disabled" $GREEN
    } catch { Log "    FAIL: Not applied" $RED }
}
function Do-TrimServices {
    Log "[*] Trimming non-essential background services..." $CYAN
    $services = @("SysMain","DiagTrack","WSearch","Spooler","MapsBroker","RetailDemo","WMPNetworkSvc")
    foreach ($svc in $services) {
        try {
            $s = Get-Service -Name $svc -ErrorAction SilentlyContinue
            if ($s -and $s.Status -eq 'Running') { Stop-Service -Name $svc -Force -ErrorAction SilentlyContinue }
            if ($s) { Set-Service -Name $svc -StartupType Manual -ErrorAction SilentlyContinue; Log "    OK: $svc set to Manual" $GREEN }
        } catch { Log "    SKIP: $svc" $YELLOW }
    }
}
function Do-BackgroundApps {
    Log "[*] Restricting UWP background apps..." $CYAN
    try {
        Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" -Name "GlobalUserDisabled" -Value 1 -Type DWord -Force -ErrorAction SilentlyContinue
        Log "    OK: Background apps restricted" $GREEN
    } catch { Log "    FAIL: Not applied" $RED }
}
function Do-NetworkAggressive {
    Log "[*] Applying aggressive network tweaks..." $CYAN
    try {
        $ifPath = "HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces"
        Get-ChildItem $ifPath | ForEach-Object {
            Set-ItemProperty -Path $_.PSPath -Name "TcpAckFrequency" -Value 1 -Type DWord -Force -ErrorAction SilentlyContinue
            Set-ItemProperty -Path $_.PSPath -Name "TCPNoDelay" -Value 1 -Type DWord -Force -ErrorAction SilentlyContinue
            Set-ItemProperty -Path $_.PSPath -Name "TcpDelAckTicks" -Value 0 -Type DWord -Force -ErrorAction SilentlyContinue
        }
        Log "    OK: Nagle's Algorithm disabled" $GREEN
        New-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Psched" -Force | Out-Null
        Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Psched" -Name "NonBestEffortLimit" -Value 0 -Type DWord -Force
        Log "    OK: QoS bandwidth reserve removed" $GREEN
        netsh int tcp set global autotuninglevel=normal | Out-Null
        netsh int tcp set global ecncapability=disabled | Out-Null
        netsh int tcp set global rss=enabled | Out-Null
        netsh int tcp set heuristics disabled | Out-Null
        netsh int tcp set global timestamps=disabled | Out-Null
        Log "    OK: TCP stack tuned" $GREEN
        netsh int udp set global uro=disabled | Out-Null
        Log "    OK: UDP receive offload disabled" $GREEN
        Get-NetAdapter | Where-Object {$_.Status -eq "Up"} | ForEach-Object {
            try {
                Disable-NetAdapterPowerManagement -Name $_.Name -ErrorAction SilentlyContinue
                Set-NetAdapterAdvancedProperty -Name $_.Name -DisplayName "Energy Efficient Ethernet" -DisplayValue "Disabled" -ErrorAction SilentlyContinue
            } catch {}
        }
        Log "    OK: NIC power saving disabled" $GREEN
        ipconfig /flushdns | Out-Null
        Log "    OK: DNS cache flushed" $GREEN
    } catch { Log "    FAIL: Some network tweaks skipped (driver dependent)" $RED }
}
function Do-VisualEffects {
    Log "[*] Setting Visual Effects to Performance mode..." $CYAN
    try {
        Set-ItemProperty -Path "HKCU:\Control Panel\Desktop" -Name "UserPreferencesMask" -Value ([byte[]](144,18,3,128,16,0,0,0)) -Force
        Set-ItemProperty -Path "HKCU:\Control Panel\Desktop\WindowMetrics" -Name "MinAnimate" -Value 0 -Force
        Log "    OK: Visual effects minimized" $GREEN
    } catch { Log "    FAIL: Not applied" $RED }
}
function Do-CleanTemp {
    Log "[*] Cleaning temp files..." $CYAN
    try {
        Get-ChildItem -Path $env:TEMP -Recurse -Force -ErrorAction SilentlyContinue | Remove-Item -Force -Recurse -ErrorAction SilentlyContinue
        Log "    OK: Temp cleaned" $GREEN
    } catch { Log "    OK: Partially cleaned (files in use)" $YELLOW }
}

# ===================== EVENTS =====================
$BtnUnlock.Add_Click({
    if ($TxtKey.Password -eq $ValidKey) {
        $LoginView.Visibility = "Collapsed"
        $MainView.Visibility = "Visible"
    } else {
        $LblError.Text = "Invalid key. Try again."
        $TxtKey.Password = ""
    }
})

$BtnRestart.Add_Click({
    $r = [System.Windows.MessageBox]::Show("Restart now?","Confirm","YesNo")
    if ($r -eq "Yes") { Restart-Computer -Force }
})

$BtnApply.Add_Click({
    $BtnApply.IsEnabled = $false
    $LblStatus.Text = "Working..."
    $LogText.Inlines.Clear()
    Log "===== HIGH CLASS - START =====" $CYAN

    $boxes = Get-CheckBoxes
    $map = @(
        { Do-RestorePoint }, { Do-PowerPlanFade }, { Do-GPUScheduling }, { Do-GPURenderAhead },
        { Do-Win32Priority }, { Do-GamePriority }, { Do-DisableGameDVR }, { Do-InputQueue },
        { Do-MouseAcceleration }, { Do-DesktopResponsiveness }, { Do-DisableTSX }, { Do-KernelTimer },
        { Do-TrimServices }, { Do-BackgroundApps }, { Do-NetworkAggressive }, { Do-VisualEffects },
        { Do-CleanTemp }
    )
    for ($i=0; $i -lt $boxes.Count; $i++) {
        if ($boxes[$i].IsChecked) {
            [System.Windows.Forms.Application]::DoEvents()
            & $map[$i]
        }
    }
    Log "===== DONE. Restart recommended. =====" $CYAN
    $LblStatus.Text = "Done. Restart your PC for full effect."
    $BtnApply.IsEnabled = $true
})

Add-Type -AssemblyName System.Windows.Forms
[void]$window.ShowDialog()
