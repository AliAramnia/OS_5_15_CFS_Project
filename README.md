# Enhancing and Experimenting with the Linux Scheduler
-------------------------------------------------------
## Group 1

**Author:**  
- Ali Aramnia — s338956@studenti.polito.it  

**Project Name:** Blue  
**GitHub Page:** https://aliaramnia.github.io  
**University:** Politecnico di Torino (POLITO)  
**Course:** Operating Systems – 2025  

**Supervisor:**  
- Professor Stefano Di Carlo  
- stefano.dicarlo@polito.it  

---

## 📘 Project Overview

This project focuses on enhancing and experimenting with the Linux process scheduler, specifically the **Completely Fair Scheduler (CFS)** in **Linux Kernel 5.15**.

The main contribution of this work is the design and implementation of a **dynamic I/O Boost mechanism** for CFS.  
The goal is to improve system responsiveness and fairness in mixed CPU-bound and I/O-bound workloads by temporarily prioritizing I/O-intensive tasks.

---

## 🎯 Objectives

1. Gain hands-on experience with Linux kernel development.  
2. Understand the internal design and behavior of the Linux CFS scheduler.  
3. Design and implement a custom scheduling enhancement (I/O Boost).  
4. Benchmark and compare the modified scheduler against the baseline Linux CFS.  

---

## 🧠 Learning Outcomes

By completing this project, students will be able to:

- Describe the architecture of the Linux scheduler and CFS internals.  
- Modify, compile, and deploy a custom Linux kernel.  
- Design and evaluate scheduling policies for real workloads.  
- Collect, log, and analyze scheduling metrics and performance data.  

---

## 🚀 Project Description: I/O Boost for CFS

The project enhances the **Completely Fair Scheduler (CFS)** by introducing a **dynamic I/O Boost mechanism**.

### Motivation

In the default CFS implementation, I/O-bound tasks may suffer from reduced responsiveness when competing with CPU-bound tasks.  
This project addresses the issue by detecting I/O-bound behavior and temporarily boosting task priority after I/O wait phases.

### Core Idea

- Tasks that frequently block for I/O are detected during wait states.
- These tasks receive a temporary priority boost by **reducing their `vruntime`**.
- The boost is **adaptive**, **bounded**, and **rate-limited** to prevent starvation or unfairness.

---

## 🔧 Key Scheduler Modifications

The following changes were introduced to the Linux kernel scheduler:

- Added new fields to `struct sched_entity`:
  - `io_wait_weight`
  - `last_boost_time`
- Modified `update_curr()`:
  - Weighted increment/decrement of `io_wait_weight` based on task behavior.
- Modified `place_entity()`:
  - Adaptive `vruntime` reduction (boost) for I/O-bound tasks.
  - Cooldown mechanism to avoid excessive boosting.
  - Maximum boost cap to preserve fairness.

---

## ⚙️ Tunable Parameters

The I/O Boost mechanism is controlled using the following parameters:

```c
#define COOLDOWN_NS             6234789ULL
#define WEIGHT_THRESHOLD        5
#define BOOST_PER_WEIGHT_NS     1378923ULL
#define MAX_BOOST_NS            9432176ULL
#define WEIGHT_CAP              18
