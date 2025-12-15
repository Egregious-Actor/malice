<# :
# --- BASH SECTION (Linux/macOS) ---
# The line above '<# :' is interpreted by Bash as a redirection/comment hack.
# PowerShell sees it as the start of a block comment.

# Define Colors
GREEN='\033[0;32m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

echo "Initializing installer..."
sleep 1

# Function for progress bar
draw_bar() {
    local task=$1
    echo -ne "${CYAN}$task${NC} "
    for i in {1..50}; do
        echo -ne "\r${CYAN}$task${NC} ["
        printf "%0.s#" $(seq 1 $i)
        printf "%0.s." $(seq 1 $((50 - i)))
        echo -ne "] $((i * 2))%"
        sleep 0.05
    done
    echo -e " ${GREEN}DONE${NC}"
}

draw_bar "Disabling Disabler "
draw_bar "Verifying Remote Override  "
draw_bar "Seeding Exotic Malware Inside TPM "

echo -e "\n${GREEN}Installation Complete.${NC}"
exit
# The exit command above stops Bash from reading the PowerShell section below.
# : #>

# --- POWERSHELL SECTION (Windows) ---
# PowerShell ignores everything above because it was wrapped in <# ... #>

Write-Host "Initializing installer..."
Start-Sleep -Seconds 1

function Draw-Bar {
    param([string]$Task)
    Write-Host -NoNewline -ForegroundColor Cyan "$Task "
    
    for ($i = 1; $i -le 50; $i++) {
        $percent = $i * 2
        $hashes = new-object String('#', $i)
        $dots = new-object String('.', (50 - $i))
        
        # \r equivalent in PS is $([char]13)
        Write-Host -NoNewline "$([char]13)$Task [$hashes$dots] $percent%"
        Start-Sleep -Milliseconds 50
    }
    Write-Host -ForegroundColor Green " DONE"
}

Draw-Bar "Downloading Core Assets"
Draw-Bar "Verifying Checksums  "
Draw-Bar "Installing Modules   "

Write-Host -ForegroundColor Green "`nInstallation Complete."
