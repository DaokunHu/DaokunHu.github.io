---
layout: paper
author:
  - Daokun Hu*: Hunan University
  - Zhiwen Chen*: Hunan University
  - Wenkui Che:  Hunan University
  - Jianhua sun: Hunan University
  - Hao Chen: Hunan University

title: "Halo: A Hybrid PMem-DRAM Persistent Hash Index with Fast Recovery"
conf_link: https://dl.acm.org/journal/pacmmod
conf_name: Proceedings of the 2022 International Conference on Management of Data (SIGMOD) 2022
paper_link:  https://dl.acm.org/doi/10.1145/3514221.3517884
code_link:  https://github.com/HNUSystemsLab/Halo
---
## ABSTRACT
Hash index, a fundamental component in many data management systems, can benefit from the emerging persistent memory (PMem) to achieve high performance and instant recovery. However, existing persistent hash indexes are suboptimal in at least three aspects.
First, their performance suffers from the mismatch between small random write and access granularity of PMem hardware. 
Second, none of them are aware of the significance of write amplification caused by memory allocators and synchronization primitives. Third, hybrid designs (PMem+DRAM) focus on improving throughput at the cost of extremely long recovery time.
In this paper, we present the design and implementation of Halo, a hybrid hash index for PMem+DRAM environment, featuring a specifically designed volatile index and log-structured persistent storage layout. In order to suppress write amplification caused by memory allocators and to facilitate recovery, we propose Halloc, a highly-efficient memory manager for Halo. In addition, we propose mechanisms such as batched writes, prefetching for hybrid reads, and reactive snapshot to further optimize performance.
We conduct extensive evaluations on a 32-core platform equipped with Intel Optane DC Persistent Memory Modules (DCPMM). 
The results show that Halo achieves up to 17.5x and 81.2x higher read and write throughput than state-of-the-art hash indexes under a wide range of workloads. Halo also outperforms current hybrid designs in recovery speed, which is 1 to 2 orders of magnitude faster.

## Introduction
This paper summarizes the changing characteristics and scale of workloads in production systems, proposing the necessity of new memory technologies to address these changes. Persistent memory (PMem) is attracting considerable attention due to its large capacity, byte-addressability, persistence, and DRAM-scale latency. Various PMem technologies have been proposed, including PCM, STT-RAM, Memristor, ReRAM, and 3D-XPoint. PMem is particularly beneficial in key-value stores and database systems, especially for hash indexes (hash tables). Designing PMem hash indexes faces two major challenges: reducing writes to enhance performance, and ensuring crash consistency.


Current designs based on assumptions about PMem hardware may not be entirely accurate, with new research revealing more complexities in PMem hardware, such as DCPMM's nuanced read/write performance and bandwidth limitations. Existing PMem hash indexes underperform in three key areas: addressing performance issues caused by small random writes, recognizing write amplification due to memory allocators and synchronization primitives, and relying solely on PMem architecture.


This paper proposes Halo hashing, a high-performance hybrid hash index for PMem+DRAM environments. Halo separates structural metadata and user data, offloading additional reads and writes to DRAM. It features a volatile index called CRHT, incorporates per-core buffers and log-structured storage to mitigate write amplification, and employs lock-free designs to reduce synchronization overhead. The paper also presents Halloc, an efficient memory manager that allocates memory incrementally and facilitates recovery. Various optimizations such as batched writes, prefetching, and reactive snapshots improve throughput and recovery performance.


## Key contributions include:

* Introducing Halo, a hybrid persistent hash index achieving significantly higher performance.
* Presenting Halloc, which reduces memory management overhead and aids recovery.
* Implementing optimizations that enhance read/write throughput and recovery performance.
* Providing comprehensive evaluations of Halo on Intel Optane DCPMM, validating design decisions with benchmarks like PiBench and YCSB.

## Architecture
<img src="micro.png"  style="zoom: 20%;" />

As shown in figure above, our proposed hashing scheme is called Halo, which has a hybrid architecture that is composed of a DRAM part and a PMem part.
The DRAM part includes the following components:
* CRHT, a volatile hash table that leverages a two-level structure to support concurrent resizing, and each entry in the directory points to a segment table.

* A set of buffers used to accumulate insert and search requests for each core.

* Halloc, a highly-efficient memory manager for Halo. It maintains two kinds of metadata (Halloc-D and Halloc-P) for memory blocks in DRAM and PMem (i.e., DPages and PPages), respectively. Halloc-D is used to organize the DPages assigned to a segment table, while Halloc-P is used to organize the PPages assigned to a core. Thus, there are multiple Halloc-D and Halloc-P.

* DPage table for indexing DPages.

* PPage table for indexing PPages.

The components in PMem are relatively simple. It contains PPages assigned to different cores and a PMem region to store per-segment-table snapshots. PPages are used to store compacted log entries with necessary metadata and managed by the per-core PMem allocator. The compacted log entries can be addressed through the values stored in CRHT. Next, we introduce the details of each component.

The main reason to leverage a hybrid architecture is that with this architecture, operations that incur extra PMem reads and writes can be offloaded to DRAM to improve performance. PMem-only designs require maintaining a large amount of structural metadata. For instance, a 256-byte bucket in Dash has 32-byte metadata (accounting for 12.5%). When inserting or deleting key-value pairs, the metadata should be updated consistently, resulting in extra PMem writes. In addition, structural modification operations (such as resizing and splitting) incur a tremendous amount of PMem accesses, especially during full-table rehashing.

## Performance
<img src="per1.png"  style="zoom: 80%;" />