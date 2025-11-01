# Enhancing and Experimenting with the Linux Scheduler
===
# group1

Authors:  
- Ali Aramnia — s338956@studenti.polito.it  
- Mobin Shaker — s339385@studenti.polito.it  

Project Name: Blue  
GitHub Page: [aliaramnia.github.io](https://aliaramnia.github.io)  
University: Politecnico di Torino (POLITO)  
Course: Operating Systems – 2025  

Supervisor:  
Professor Stefano Di Carlo  
stefano.dicarlo@polito.it  

---

## 📘 Project Overview
This project focuses on enhancing and experimenting with the Linux process scheduler, in particular the Completely Fair Scheduler (CFS).  
The aim is to explore how modern operating systems schedule processes, and to implement meaningful extensions that improve performance, fairness, or responsiveness.

---

## 🎯 Objectives
1. Gain hands-on experience with Linux kernel development.  
2. Understand the internal design of the Linux scheduler (CFS).  
3. Implement and test custom scheduling policies or improvements.  
4. Benchmark and compare the modified scheduler against the baseline Linux CFS.  

---

## 🧠 Learning Outcomes
By completing this project, students will be able to:
- Describe the architecture of the Linux scheduler.  
- Modify and recompile the Linux kernel.  
- Design and evaluate scheduling algorithms.  
- Collect, log, and interpret scheduling metrics.  

---

## ⚙️ Development Environment

| Component | Description |
|----------|-------------|
| OS | Ubuntu (VirtualBox VM) |
| Kernel | Linux 5.15  |
| Virtualization | QEMU / VirtualBox |
| VCS | Git + GitLab (course server) |
| Repository | https://baltig.polito.it/os2024/group1.git |

---

## 🧩 Project Structure

```text
Enhancing_and_Experimenting_with_the_Linux_Scheduler/
├── report/                # Final report 
├── presentation/          # Slides for oral exam (PDF)
├── scripts/               # Benchmark / automation scripts
├── patches/               # Kernel patch files
├── benchmarks/            # Results of experiments
├── logs/                  # Scheduler/debug logs
├── kernel_patches/        # Modified scheduler source / extra code
└── README.md              # This file
