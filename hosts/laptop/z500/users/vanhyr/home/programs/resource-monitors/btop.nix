{
  #lib,
  ...
}:
{
  programs.btop = {
    enable = true;
    settings = {
      #color_theme = "/home/vanhyr/.config/btop/themes/catppuccin_mocha.theme";
      theme_background = true;
      truecolor = true;
      force_tty = false;
      presets = "cpu:1:default,proc:0:default cpu:0:default,mem:0:default,net:0:default cpu:0:block,net:0:tty";
      vim_keys = true; # conflicting keys for h:"help" and k:"kill" is accessible while holding shift
      disable_mouse = false;
      rounded_corners = true;
      terminal_sync = true; # use terminal synchronized output sequences to reduce flickering on supported terminals
      graph_symbol = "braille";
      graph_symbol_cpu = "default";
      graph_symbol_gpu = "default";
      graph_symbol_mem = "default";
      graph_symbol_net = "default";
      graph_symbol_proc = "default";
      shown_boxes = "cpu mem net proc"; # available values are "cpu mem net proc" and "gpu0" through "gpu5"
      #shown_boxes = "cpu gpu0 mem net proc"; # available values are "cpu mem net proc" and "gpu0" through "gpu5"
      update_ms = 2000;
      proc_sorting = "cpu lazy";
      proc_reversed = false;
      proc_tree = false;
      proc_colors = true;
      proc_gradient = true;
      proc_per_core = false;
      proc_mem_bytes = true;
      #proc_cpu_graphs = true;
      proc_cpu_graphs = false;
      proc_info_smaps = false; # use /proc/[pid]/smaps for memory information in the process info box (very slow but more accurate)
      proc_left = false;
      proc_filter_kernel = false; # filter processes tied to the Linux kernel(similar behavior to htop)
      proc_follow_detailed = true; # should the process list follow the selected process when detailed view is open
      proc_aggregate = false; # in tree-view, always accumulate child process resources in the parent process
      keep_dead_proc_usage = false; # should cpu and memory usage display be preserved for dead processes when paused
      cpu_graph_upper = "total";
      cpu_graph_lower = "total";
      show_gpu_info = "Auto"; # if gpu info should be shown in the cpu box, available values = "Auto", "On" and "Off"
      cpu_invert_lower = true;
      cpu_single_graph = false;
      cpu_bottom = false;
      show_uptime = true;
      show_cpu_watts = true;
      check_temp = true;
      cpu_sensor = "Auto";
      #show_coretemp = true; # show temperatures for cpu cores also if check_temp is True and sensors has been found
      show_coretemp = false; # show temperatures for cpu cores also if check_temp is True and sensors has been found
      cpu_core_map = "";
      temp_scale = "celsius";
      base_10_sizes = false;
      show_cpu_freq = true;
      freq_mode = "first"; # how to calculate CPU frequency, available values: "first", "range", "lowest", "highest" and "average"
      clock_format = "%X";
      background_update = true;
      custom_cpu_name = "";
      disks_filter = ""; # disk_filter="/boot /home/user", disks_filter="exclude=/boot /home/user"
      mem_graphs = true; # show graphs instead of meters for memory values
      mem_below_net = false;
      zfs_arc_cached = true;
      show_swap = true;
      #swap_disk = true;
      swap_disk = false;
      show_disks = true; # if mem box should be split to also show disks info
      #only_physical = true; # filter out non physical disks. Set this to False to include network disks, RAM disks and similar
      only_physical = false; # filter out non physical disks. Set this to False to include network disks, RAM disks and similar
      use_fstab = true; # read disks list from /etc/fstab. This also disables only_physical
      zfs_hide_datasets = false; # setting this to True will hide all datasets, and only show ZFS pools (IO stats will be calculated per-pool)
      disk_free_priv = false;
      #show_io_stat = true; # toggles if io activity % (disk busy time) should be shown in regular disk usage view
      show_io_stat = false; # toggles if io activity % (disk busy time) should be shown in regular disk usage view
      io_mode = false; # toggles io mode for disks, showing big graphs for disk read/write speeds
      io_graph_combined = false; # set to True to show combined read/write io graphs in io mode
      io_graph_speeds = "";
      swap_upload_download = false;
      net_download = 100;
      net_upload = 100;
      net_auto = true;
      net_sync = true;
      net_iface = "";
      base_10_bitrate = "Auto"; # "True" shows bitrates in base 10 (Kbps, Mbps), "False" shows bitrates in binary sizes (Kibps, Mibps, etc.), "Auto" uses base_10_sizes
      show_battery = true;
      selected_battery = "Auto";
      show_battery_watts = true;
      log_level = "WARNING"; # or "ERROR" "WARNING" "INFO" "DEBUG"
      save_config_on_exit = true;
      nvml_measure_pcie_speeds = true;
      rsmi_measure_pcie_speeds = true;
      gpu_mirror_graph = true;
      shown_gpus = "nvidia amd intel apple";
      custom_gpu_name0 = "";
      custom_gpu_name1 = "";
      custom_gpu_name2 = "";
      custom_gpu_name3 = "";
      custom_gpu_name4 = "";
      custom_gpu_name5 = "";
    };
  };
}
