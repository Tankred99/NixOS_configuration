{ config, pkgs, ... }:

{
  boot = {
			loader = {
					systemd-boot.enable = true;
					efi.canTouchEfiVariables = true;
			};
	};
  # users.users.USERNAME = {
  #  isNormalUser = true;
  #  description = "Tankred";
  #  extraGroups = [ "networkmanager" "wheel" "input" ];
  #  packages = with pkgs; [];
  #};	
  networking = { 
			hostName = "nixos"; # Define your hostname.
			networkmanager.enable = true;
	};
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
	system = { 
			autoUpgrade = {
					enable = true;
					allowReboot = true;
			};
	};
  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  
  # Set your time zone.
  time.timeZone = "Asia/Yekaterinburg";

  # Select internationalisation properties.
  i18n = {
			defaultLocale = "en_US.UTF-8";

			extraLocaleSettings = {
					LC_ADDRESS = "ru_RU.UTF-8";
					LC_IDENTIFICATION = "ru_RU.UTF-8";
					LC_MEASUREMENT = "ru_RU.UTF-8";
					LC_MONETARY = "ru_RU.UTF-8";
					LC_NAME = "ru_RU.UTF-8";
					LC_NUMERIC = "ru_RU.UTF-8";
					LC_PAPER = "ru_RU.UTF-8";
					LC_TELEPHONE = "ru_RU.UTF-8";
					LC_TIME = "ru_RU.UTF-8";
			};
	};
	nix.settings.experimental-features = [ "nix-command" "flakes" ];
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;
	virtualisation = {
		  vmware = {
					host = {
							enable = true;	
					};
					guest = {
							enable = true;
					};
			};
	};
	services = {
			byedpi = {
					enable = true;
			};
			xserver = {
					enable = true;
					desktopManager = {
							gnome.enable = false;
					};
					videoDrivers = [ "nvidia" "amdgpu" ];
					xkb = {
							layout = "us";
							variant = "";
					};
			};
			displayManager = {
					sddm = {
							enable = true;
							wayland.enable = true;
					};	
			};
			gvfs = {
					enable = true;
			};
			tumbler = {
					enable = true;
			};
			upower = {
					enable = true;
			};
			power-profiles-daemon = {
					enable = true;
			};
	};
	environment.systemPackages = with pkgs; [
    # System
			dotfiles
			appimage-run
			byedpi
			wtfutil
			llama-cpp
			playerctl
			wdisplays
			nwg-look
			networkmanagerapplet
			blueman
			wgpu-utils
			zip
			git
			neovim
			wget
			fastfetch
			btop
			power-profiles-daemon
			upower
			upower-notify
			firefox
			brightnessctl
			ghostty
			nwg-clipman
			cliphist
			syncthing
			libva-utils
			vdpauinfo
			mesa-demos
			amdgpu_top
			gpufetch
			gpuvis
			gpustat
			gpu-viewer
			wl-clicker
			neofetch
			kitty
			hyprshell
			vmware-workstation


	# Visual effects
			cmatrix
			cava
	
	# Development
			jetbrains.idea-community
			gnumake
			libsForQt5.qt5.qtbase
			tk
			maven
			jdk21
			gcc
			nodejs
			python3
			python313Packages.python-lsp-server
			clang-tools
			netbeans

	# Connective
			zoom-us
			telegram-desktop
			#discord

	# wine
			winetricks
			wineWowPackages.waylandFull
			steam-run

	# Games
			steam
			prismlauncher
			_2048-in-terminal
			vitetris
			nethack
			#celeste-classic
			#celeste-classic-pm
			crispy-doom
		
	# workWithFiles
			yazi
			onlyoffice-desktopeditors
			libreoffice-qt6-fresh
	
	# Media
			obs-studio
			wf-recorder
			wl-clipboard
			wl-clip-persist
			xdg-desktop-portal-hyprland
			#tplay
			vlc
			pamixer
			gimp3-with-plugins
			pavucontrol
			ffmpeg_6-full
			#fuse-7z-ng
			jq
			poppler
			fd
			fzf
			resvg
			imagemagick
	
	# Hyprland
			ashell
			waybar
			hyprpanel
			syspower
			hyprsunset
			hyprland-qtutils
			hyprpaper
			hyprpicker
			hyprlock
			swaylock-effects
			swaynotificationcenter

	# Montage
			kdePackages.kdenlive

	# Hacker
			nmap
			aircrack-ng

	# Other
			rPackages.ICED
			mesa
			zip
			keepassxc
			rofi
			grim
			slurp
			grimblast	
			obsidian
			thunderbird
			#woomer
			wireguard-ui
			qbittorrent
	];
	programs = {
			appimage = {
					enable = true;
			};
			steam = {
					enable = true;
					remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
					dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
					localNetworkGameTransfers.openFirewall = true; # Open ports in the firewall for Steam Local Network Game Transfers
			};
			xfconf = {
					enable = true;
			};
			thunar = {
					enable = true;
					plugins = with pkgs.xfce; [
							thunar-archive-plugin
							thunar-volman
					];
			};
			hyprland = {
					enable = true;
					withUWSM = true;
			};
			hyprlock = {
					enable = true;
			};
	};

	environment.sessionVariables = {
			LIBVA_DRIVER_NAME = "nvidia";
			VDPAU_DRIVER = "nvidia";
			__GLX_VENDOR_LIBRARY_NAME = "nvidia";
			GBM_BACKEND = "nvidia-drm";
	};

	hardware = {
			bluetooth.enable = true;
			graphics = {
				enable = true;
				#driSupport = true;
				enable32Bit = true;
			};

			nvidia = {
					modesetting.enable = true;
					powerManagement.enable = true;
					powerManagement.finegrained = false;
					open = false;
					nvidiaSettings = true;
					package = config.boot.kernelPackages.nvidiaPackages.stable;
			};
	};

	fonts.packages = with pkgs; [
			maple-mono.truetype
			maple-mono.NF-unhinted
			maple-mono.NF-CN-unhinted
			font-awesome
			noto-fonts
			noto-fonts-cjk-sans
			noto-fonts-color-emoji
	];
}
