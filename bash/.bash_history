pwd
cd ..
ld
ls
cd
ls
git clone https://github.com/Pokemon-ASCII/pokemon-colorscripts.git ~/.local/share/pokemon-colorscripts
git clone git@github.com:Pokemon-ASCII/pokemon-colorscripts.git ~/.local/share/pokemon-colorscripts
sudo pacman -S github-cli
sudo reflector --latest 10 --protocol https --country India,Singapore --age 12 --sort rate --save /etc/pacman.d/mirrorlist
sudo pacman -S github-cli
github-cli
gh
gh auth login
ex
cl
nvim
ex
nvim
ex
nvim
ex
cd ~/.config/nvim/
ga .
gs
gc -m "mostly added friendly-snippets  and a dashboard"
cl
ex
nvim
ex
nvim
ex
nvim
ex
exit
nvim
ex
clear
nvim
kate ~/.config/nvim/
nvim
ex
nvim
ex
kate ~/.config/nvim/
nvim
ex
exit
zellij
tmux
cl
nvim
ex
exit
rxit
thefuck rxit
exit
nvim
ex
htop
cl
btop
ex
htop
cl
exit
cmatrix
exit
cl
neofetch
cl
nvim
exit
tmux
tmux --help
tmux -T
tmux -T features
exit
cl
exit
cl
exit
cl
exit
cl
tmux
tmux ls
tmux
~/.config/tmux/
cd ~/.config/tmux/
ls
kate ~/.config/tmux/tmux.conf
tmux
cd 
tmux
exit
ex
ex
clear
ex
ex
tmux
ex
cl
tmux
ex
exit
tmux
ex
cl
ex 
ex
cl
tmux 
ex
cl
exirt
ex
tmux man
man tmux
ex
cl
tmux
ex
j
cl
man tmux
clear
tmux
clear
exit
CLEAR
clear
exit
cl
ex
cl
tmux
ex
nvim
ex
nvim
ex
git add .
gs
gc -m "final config ig"
[200~git remote add upstream~
git remote add upstream git@github.com:nvim-lua/kickstart.nvim.git
git fetch upstream
git merge upstream/master
git remote -v
git remote set-url origin https://github.com/psudocoderr/mykickstart.nvim.git
git remote -v
git checkout -b modular
git add .
git commit -m "Add changes to modular branch"
git rm lua/kickstart/plugins/autopairs.lua
git rm lua/kickstart/plugins/debug.lua
git rm lua/kickstart/plugins/gitsigns.lua
git rm lua/kickstart/plugins/lint.lua
git rm lua/kickstart/plugins/neo-tree.lua
git rm lua/kickstart/plugins/autopairs.lua
git merge upstream/modular
git status
git rm ../.github/ISSUE_TEMPLATE/bug_report.md
git rm kickstart/plugins/autopairs.lua
git rm -f kickstart/plugins/autopairs.lua
git status
git rm -f kickstart/plugins/gitsigns.lua
git rm -f kickstart/plugins/debug.lua
git rm -f kickstart/plugins/lint.lua
git rm -f kickstart/plugins/neotree.lua
git rm -f kickstart/plugins/neo-tree.lua
git status
git merge upstream/modular
git --help
git status
git commit -m "readme and bug_report"
git add ../README.md
git rm ../.github/ISSUE_TEMPLATE/bug_report.md
git rm  --cached ../.github/ISSUE_TEMPLATE/bug_report.md
git status
git commit -m "readme"
git add init.lua
cd ..
ls
cd lua
ls
cd ..
git add .
git commit -m "final config"
git push origin modular
git log
git checkout 12be5f0e5e815804dd8c76530909d9f57579e19a -- /home/lyniks0611/.config/nvim/
kate init.lua
nvim
git add .
git commit -m "Restored init.lua from commit 12be5f0"
git push origin modular
cat ~/.ssh/id_ed25519.pub
git remote -v
git remote set-url origin git@github.com:psudocoderr/mykickstart.nvim.git
git remote -v
ssh -T git@github.com
git add .
git commit -m "final checks"
git push origin modular
cl
ex
nvim
ex
journalctl
journalctl --help
ex
cd ~/IdeaProjects
ex
ani-cli
exit
lspci -knn | grep Network -A3
sudo lshw -class listed
inxi -N
nmap
clear
ex
pacman -Qs *hash-bin
clear
sudo pacman -Rns ttf-all-ms-fonts
pacman -Q libre-fix-bin
pacman -Q firefox-patch-bin
pacman -Q ttf-all-msfonts
pacman -Q ttf-all-ms-fonts
pacman -Q ttf-ms-fonts-all
rfkill list
iwctl
-iwctl
su
ip l
sudo reboot
neofetch
ex
sudo dhcpcd
ip link
sudo pacman -S dhcpcd
sudo systemctl enable --now systemd-networkd
sudo systemctl enable --now systemd-resolved
sudo nano /etc/systemd/network/20-tether.network
sudo systemctl restart systemd-networkd
ping archlinux.org
sudo pacman -Syu linux-firmware
ps aux | grep pacman
sudo rm /var/lib/pacman/db.lck
sudo pacman -Syy
sudo pacman -S linux-firmware
ip link
lspci -k | grep -A3 -i network
sudo modprobe iwlwifi
ip link
dmesg  grep iwlwifi
dmesg | grep iwlwifi
sudo dmesg | grep iwlwifi
cd Downloads/
mkdir wifi-drivers
cd wifi-drivers/
git clone https://kernel.googlesource.com/pub/scm/linux/kernel/git/firmware/linux-firmware
cd
sudo pacman -S linux-firmware-iwlwifi
git clone --filter=blob:none --sparse https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git
cd linux-firmware
git sparse-checkout set iwlwifi
diff -qr /usr/lib/firmware/iwlwifi ./iwlwifi
cd linux-firmware
rm -rf linux-firmware
git clone --filter=blob:none --no-checkout https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git
cd linux-firmware
git sparse-checkout init --cone
git sparse-checkout set iwlwifi
cd
rm -rf linux-firmware
sudo pacman -S linux firmware
sudo pacman -S linux-firmware
cd Downloads/
ls
mkdir wifi-drivers
cd wifi-drivers/
wget https://git.kernel.org/pub/scm/linux/kernel/git/iwlwifi/linux-firmware.git/snapshot/iwlwifi-fw-2025-08-18.tar.gz
git archive --remote=https://kernel.googlesource.com/pub/scm/linux/kernel/git/iwlwifi/linux-firmware.git     iwlwifi-fw-2025-08-18     iwlwifi | tar -xv
# Clone without blobs or checkout
git clone --filter=blob:none --no-checkout https://git.kernel.org/pub/scm/linux/kernel/git/iwlwifi/linux-firmware.git
cd linux-firmware
# Enable sparse-checkout
git sparse-checkout init --cone
# Only include iwlwifi firmware
git sparse-checkout set iwlwifi
# Checkout the tag you want
git checkout iwlwifi-fw-2025-08-18
shopt -s extglob
# Make a tarball of just the iwlwifi directory
tar -czvf iwlwifi-fw-2025-08-18.tar.gz iwlwifi
# Optionally remove the rest to save space
rm -rf !(iwlwifi) .git
tar -czvf ../iwlwifi-fw-2025-08-18.tar.gz iwlwifi-*
cd ~/Downloads/wifi-drivers/linux-firmware
tar -czvf ../../iwlwifi-fw-2025-08-18.tar.gz iwlwifi-*
cd ~/Downloads/wifi-drivers/linux-firmware
tar -czvf ../../iwlwifi-fw-2025-08-18.tar.gz iwlwifi-*
cd ~/Downloads/wifi-drivers/linux-firmware
ls iwlwifi-*
find . -type f -iname "iwlwifi*"
cd ..
git clone https://git.kernel.org/pub/scm/linux/kernel/git/iwlwifi/linux-firmware.git iwlwifi-fw
cd iwlwifi-fw
git checkout iwlwifi-fw-2025-08-18
cd ..
# Remove the big repo first
rm -rf ~/Downloads/wifi-drivers/linux-firmware
rm -rf ~/Downloads/wifi-drivers/iwlwifi-fw
# Clone the Intel-only firmware repo
git clone https://git.kernel.org/pub/scm/linux/kernel/git/iwlwifi/linux-firmware.git iwlwifi-fw
cd iwlwifi-fw
# Checkout the tag you want
git checkout iwlwifi-fw-2025-08-18
ls -lh
tar -czvf ../iwlwifi-fw-2025-08-18.tar.gz iwlwifi-*.ucode iwlwifi-*.pnvm
ls
cd ..
ls
mkdir ~/Downloads/iwlwifi-only
cp iwlwifi-*.ucode iwlwifi-*.pnvm ~/Downloads/iwlwifi-only/
dmesg | grep iwlwifi
sudo dmesg | grep iwlwifi
sudo cp ~/path-to-your-download/iwlwifi-cc-a0-77.ucode /lib/firmware/
ls
cf iwlwifi-only
cd iwlwifi-only
ls
pwd
sudo cp ~/home/lyniks0611/Downloads/wifi-drivers/iwlwifi-only/iwlwifi-cc-a0-77.ucode /lib/firmware/
sudo cp /home/lyniks0611/Downloads/wifi-drivers/iwlwifi-only/iwlwifi-cc-a0-77.ucode /lib/firmware/
sudo modprobe -r iwlwifi
sudo modprobe iwlwifi
sudo modprobe -r iwlwifi
clear
cd
ls
cd Downloads/
ls
cd drivers/
ls
cd wifi
;s
ls
cl
ex
exit
~/.config/tmux/tmux.conf
~/.config/tmux/
cd ~/.config/tmux/
ls
cd -
kate ~/.config/tmux/tmux.conf
cl
tmux
exit
cl
tmux
git clone https://github.com/tmux-plugins/tpm ~/.config/tmux/.tmux/plugins/tpm
exit
exit
clear
tmux
tmux - kill-server
tmux - kill-session
tmux --help
man tmux
tmux list-sessions
tmux kill-session
tmux list-sessions
tmux
clear
tmux
tmux kill-session
exit
cl
ls ~/.tmux/plugins/tpm
ls ~/.config/.tmux/plugins/tpm
ls ~/.config//tmux/.tmux/plugins/tpm
ls ~/.config/tmux/.tmux/plugins/tpm
tmux
tmux -kill session
tmux kill-session
tmux list-session
clear
exit
nvim
exit
:q
exit
tmux
tmux kill-session
exit
mkdir -p $HOME/.local/bin
nano $HOME/.local/bin/cht.sh
chmod +x $HOME/.local/bin/cht.sh
echo $PATH
source ~/.bashrc 
nano $HOME/.local/bin/cht.sh
source ~/.bashrc 
nano $HOME/.local/bin/cht.sh
source ~/.bashrc 
exit
clear
yay -S cht.sh-bin
curl cht.sh
cht.sh
cl
ex
nvim
ex
cl
~/.bashrc
kate ~/.bashrc
zoxide import --from=autojump "/path/to/autojump/db"
zoxide import --from=autojump "/usr/share/autojump/autojump.sh"
zoxide import --from=autojump "/usr/share/autojump/db"
sudo pacman -S autojump
yay -S autojump
nvim
zoxide import --from=autojump "/usr/share/autojump/autojump.sh"
nano ~/.bashrc
cdi
zi
z
source ~/.bashrc
cdi
exit
which cd
sudo pacman -S zoxide
clear
exit
xit
exit
tmux
tmux kill-session
tmux
pacman -S ghostty
sudo pacman -S ghostty
ghostty
exit
cdi
nano ~/.bashrc
source ~/.bashrc
nano ~/.bashrc
source ~/.bashrc
cdi
cd 
which cd
exit
nvim
exit
eza
eza --help
exit
powertop
sudo powertop
exit
ex
ex
exit
exit
exit
glow
cd Downloads/
ls
cd books
ls
glow ISLP_website.pdf 
clear
cd -
cd
clear
exit
showmethekey-gtk
exit
yay showmethekey
showmethekey
exit
ghostty +list-themes
cd dotfiles/
ls
mkdir bash
cd bash
mv ~/.bashrc ~/.bash_profile ~/.bash_logout ~/.bash_profile.bak ~/.bashrc.save ~/.bashrc.save.1 bash/
mv ~/.bashrc ~/.bash_profile ~/.bash_logout ~/.bash_profile.bak ~/.bashrc.save ~/.bashrc.save.1
cd ..
mv ~/.bashrc ~/.bash_profile ~/.bash_logout ~/.bash_profile.bak ~/.bashrc.save ~/.bashrc.save.1
mv ~/.bashrc ~/.bash_profile ~/.bash_logout ~/.bash_profile.bak ~/.bashrc.save ~/.bashrc.save.1 ~/dotfiles/bash/
cd bash
ls
cd ..
ls
CD dotfiles
cd dotfiles/
stow bash
exit
cd dotfiles
stow zsh
stow vim
stow git
stow python
stow node
mkdir zsh
mkdir vim
mkdir git
mkdir python
mkdir node
cd
mv ~/.zshrc ~/.zsh_history ~/.zprofile ~/.zshenv ~/.zlogin zsh/
mv ~/.zshrc ~/.zsh_history ~/.zprofile ~/.zshenv ~/.zlogin ~/dotfiles/zsh/
cd dotfiles
ls
stow zsh
mv ~/.vimrc ~/.viminfo ~/dotfiles/vim/
mv ~/.gitconfig  ~/dotfiles/git/
mv ~/.python_history  ~/dotfiles/python/
mv ~/.node_repl_history  ~/dotfiles/node/
stow vim
stow git
stow python
stow node
clear
eit
exit
chsh -s /usr/bin/nu
exit
echo $SHELL
chsh -s /usr/bin/nu
nu
exit
cd Downloads/
cd ..
cd dotfiles/
stow tokyo-night
cd..
cd .. 
cd .config/session/
ls
cd ..
starship
ls
exit
sudo chsh -s /usr/bin/nu
exit
cd dotfiles/
nvim tmux starship zoxide ghostty
mkdir nvim tmux starship zoxide ghostty
ls
mkdir cht_sh
ls
stow bin
ls
cd bin
ls
stow bin
cd ..
stow bin
stow nvim
cd .config
stow nvim
cd ..
stow nvim
stow tokyo-night/
stow tmux
stow ghostty/
stow gh
stow klassy
stow neotech
stow ~/dotfiles/neotech
stow neotech
stow neofetch
stow nushell
stow rclone-browser/
stow starship/
stow -D starship/
exit
nano ~/.bashrc
source ~/.bashrc
clear
exit
stow starship/
stow starship
exit
