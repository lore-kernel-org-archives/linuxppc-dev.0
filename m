Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C32B606A333
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 12:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3CT2Xfi
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtJ1f4QtVz3bSF;
	Mon, 21 Dec 2026 23:47:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25" arc.chain=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797849825;
	cv=pass; b=hH5gY8G+4ZZeLwYxANFEhmr0cQMLYUjMrwU48GLlTWK7qcntGdUUunN93A6fijYegph+rVusITvE2RixSOWZbWbM0HHMHN6k1gnACz8H36T5RWoEZro7Djhx2ohHt3uh8QL6+0NLKtw/WUWLI9I2Wdqb6uYob1Tu8A8fKi7IzNDsa2wG1EOjTeNP7XnWTLOwFkIOD7Z9ex/mHiQqI1C/93Bd0a0d4BFy6w91loeNMGOS5hnGfq6xvR0Ikrd+N6uRryI6gMR6D6FcDDp/6m3t+BEP6qclC7sTPDU7hNR/Ez2ldrd01ViiFzT17Av3u1qgjKYqICLM1874e701zryOrQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797849825; c=relaxed/relaxed;
	bh=c/tgyC+3y14/XFVL+398JvpZFKTQWGopGzbIuto7+Js=;
	h=From:Subject:Date:Message-Id:MIME-Version:Content-Type:To:Cc; b=itiDXJBcmVrW6bgEoE0EoQYSf6uG1QYvISjfPu3c7l4w1DdyY68ObGg6Dljv0yw3HrHK6GKmVpWXTVCxB8YKBlEdtY9axFtNO6UKbEM+pVyFWW/wA21IiV0B6YFYeSPggeZKdvRQ41PCbW7JYT1xsyTajvQku8+KeL6nn654oUVS5ZjD6KUHegA4cRODYM9RkKIJTM6kt4OZoBPm7BVo6LduIDHX7ARvEBioM/gdPo8IiEAqo0CbrjlxTrpoAsn6I1rAQhNQshvTUy/2/6WLcsNzOYZe3agyQxhlkw+Fk9w82EFr07w1QmRczlxNy637kjaZj9uNvI0H07fM3A2TEw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3CT2Xfi; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=devnull+pavee.zheng.gmail.com@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3CT2Xfi;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=devnull+pavee.zheng.gmail.com@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtFH420PZz3bSn
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 21:43:44 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 14D4443CA5;
	Mon, 21 Dec 2026 10:43:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797849821;
	b=e3feH0OXyICD1DbbIXV59Vu48rQ8JytoXLgwsesjINqM9+MqPYTpq3+n6LSJ2YPJUQmE
	 syMWpCPbSvBwdMHUgE9JiNfWTGNh+8s1Fe76xOgqZzb30f02DuD3SJRnK4ZQWxT2gUigt
	 eyfDQN4FBx8pt51y0vcHI0b5rodrHEe4yZwVthtm+yDN6lCDchY7XSGPhRM2TUc59IyRp
	 3Fx5UxmhMLYXj4vAFEwc1wLMjOBdLajDl2Fk5ciyv+NqS2xTd9XCFKDYGo11XeA+EwHIh
	 tyjwe9HiFab04OW9nbSA5LpIKGezDTiMJel+FC1hh+15F3nmLOqV+e6uhwEug6VII1w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797849821;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=c/tgyC+3y14/XFVL+398JvpZFKTQWGopGzbIuto7+Js=;
	b=U0Ego9h1ZsVQB1kV5JDY6k6PoBh2Jtc+QYGw8LK4FsF2j0hj9QzcN7FPVpnV+HHg7uo8
	 vJnxaUdIn4hKsCcNvikGUck6ejgLnrxVFsDK6rspl5u5KQ5A8qQ/xc/lbMm+MPUfgvN19
	 rwmjHzToKwhuMIcuqUUNAVWlp3EgrKCQN1TLYivjzG3xXgLrG0OWZ98F5t7Nd3TDjWko+
	 FyaHHijcF7HkkuKYBnnL2GVeqbhYEpjhbWpD9ghkSPl6ofcLshLdM1z899wThZgDK3M1p
	 BCtL3vDEt5Ld8zPmm+j7/8GNykKEOY9NVbnirVaoeHOXcCuK5U0ZTaXol01Q/pXOHyw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A2E4F1F000DA;
	Mon, 21 Dec 2026 10:43:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849821;
	bh=c/tgyC+3y14/XFVL+398JvpZFKTQWGopGzbIuto7+Js=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=G3CT2XfiAdMJlu2rXar8t8+lBDmlbbOu/SkHLxd6XpkCmDMSeXSa0j1nlScwFJMQ8
	 xSUvLr5abR1EEOhkq8k1c7JpaqZegqtTkRg+AAh/61uUAXLpcL4UUhoohyNMb1CwAJ
	 WzS4yk+LzxOG/IU88GWFu0RSQVPFtAKQxK/4wXb5ohAWU+3vFteUsOrLcSKVqfo0SP
	 aFmYk0I+1WwaZvNeYZAUvZ3nmxPqbZx/OQoMyX1njC4WL1qkLF+96b0rBp7SZajOhl
	 B03wCJGbrv4YuAo4BKy6BuBV4VxmKehuWlnJ7HJuT30eFFXj67SjyX1wkrgiyKp6vN
	 as500WxsoE30A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EFFC2561B2;
	Mon, 21 Dec 2026 10:43:38 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Subject: [PATCH 0/5] mm/gup, x86, riscv: Fix PROT_NONE and userfaultfd-wp
 handling on huge PUDs
Date: Mon, 21 Dec 2026 18:43:35 +0800
Message-Id: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com>
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDMBBA4avIrDtgRiimVyldxGSajKgN+SkF8
 e5N6/KDx9shcxLOcOt2SPyWLK+tQV06sMFsnlFcM1BPV0WkMJpiAz7lg+tKGKvDUD2XZUJfIxq
 iftDO6kGP0B4xcUv///vjdK7TzLb8pnAcX72/3tWBAAAA
X-Change-ID: 20261221-patch-fix-mm2-pud-hugetlb-gup-a22039dc9398
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 Dave Hansen <dave.hansen@linux.intel.com>, 
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
 "Kiryl Shutsemau (Meta)" <kas@kernel.org>, 
 Guillaume Morin <guillaume@morinfr.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, 
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Alexander Gordeev <agordeev@linux.ibm.com>, 
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>, 
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Sven Schnelle <svens@linux.ibm.com>, 
 Martin Schwidefsky <schwidefsky@de.ibm.com>, Arnd Bergmann <arnd@arndb.de>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-s390@vger.kernel.org, linux-arch@vger.kernel.org, 
 Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797849817; l=5192;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=42bMOKZF+cP9JqDVuaepcx5bnbWNykB6Ps3UafjLfKU=;
 b=GNocubuJvcbv2kou/Z2jMhlj831xbTs+0a+915yXz6bZfxeO9m1GyBFypOYEupRHMQ28+QP9H
 48xYyIoqEmaBAW0tmgRg+5flfMt1BANZXn4VIF9q8p68HTHvDSYLN9N
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This 5-patch series fixes missing PROT_NONE and userfaultfd-wp checks on
huge PUD lookup paths in GUP/HMM, fixes x86 and riscv pud_present() to
treat PROT_NONE PUD leaves as present per the generic pgtable contract,
and adds a boot-time debug_vm_pgtable check for huge PUD protnone
helpers.

Patch ordering is bisectable and intentional:

1. Patch 1 defines pud_protnone() across all CONFIG_ARCH_HAS_PTE_PROTNONE
   architectures (plus the generic fallback) and wires it into
   gup_fast_pud_leaf(), follow_pud_mask(), follow_huge_pud(), and
   pud_to_hmm_pfn_flags(). This closes the existing s390 2 GiB HugeTLB
   GUP-fast PROT_NONE read bypass, enforces VM_UFFD_RWP on huge PUDs,
   and serves as a prerequisite before x86/riscv treat PROT_NONE PUDs
   as present.
2. Patch 2 defines pud_uffd() and userfaultfd_huge_pud_wp() and enforces
   userfaultfd-wp in can_follow_write_pud() so FOLL_FORCE|FOLL_WRITE
   cannot silently overwrite uffd-wp protected 1 GiB HugeTLB pages.
3. Patch 3 includes _PAGE_PROTNONE in x86's pud_present(), fixing the
   infinite FOLL_FORCE GUP livelock on mprotect(PROT_NONE) 1 GiB
   HugeTLB mappings and !pud_present() warnings on PROT_NONE huge PUDs.
4. Patch 4 includes _PAGE_PROT_NONE in riscv64's pud_present(), fixing
   both the 1 GiB HugeTLB FOLL_FORCE GUP livelock and PROT_NONE 1 GiB
   DAX PUD walkers descending into change_pmd_range() / pud_bad().
5. Patch 5 adds pud_protnone_tests() to mm/debug_vm_pgtable.c.

Note for stable backports prior to commit c6f11553c067 ("mm: decouple
protnone helpers from CONFIG_NUMA_BALANCING"): architectures inheriting
the generic pud_access_permitted() fallback (specifically s390 and
riscv, where riscv defconfig disables CONFIG_NUMA_BALANCING) must define
pud_protnone() unconditionally rather than gating it on
CONFIG_NUMA_BALANCING, so gup_fast_pud_leaf() cannot bypass PROT_NONE
when CONFIG_NUMA_BALANCING is disabled.

Based on mm/core.git for-next (e9b6349f5e89).

An AI coding assistant helped audit the GUP and arch pgtable paths,
prepare the patches and commit messages, and run the container build
and QEMU verification.

Verification (Debian 12 arm64 container, gcc 12.2.0,
x86_64-linux-gnu-gcc 12.2.0, qemu-system-x86_64, qemu-system-aarch64):
- W=1 build matrix (0 warnings in touched files):
  - x86_64 full (THP=y, HUGETLB_PAGE=y, USERFAULTFD=y, HMM_MIRROR=y,
    DEBUG_VM_PGTABLE=y)
  - x86_64 THP=n + HUGETLB_PAGE=y + USERFAULTFD=y
  - x86_64 USERFAULTFD=n + NUMA_BALANCING=n
  - arm64 full (4K pages, 1 GiB PUD HugeTLB)
  - arm64 THP=n + HUGETLB_PAGE=y + USERFAULTFD=y
- x86_64 QEMU (-cpu max,+pdpe1gb, hugepagesz=1G, DEBUG_VM_PGTABLE=y,
  proc_mem.force_override=always) and arm64 QEMU (-machine virt, 4K
  pages, hugepagesz=1G, DEBUG_VM_PGTABLE=y,
  proc_mem.force_override=always):
  - Boot-time debug_vm_pgtable passed with 0 warnings on both
    architectures (including pud_protnone_tests() on x86_64; arm64 does
    not select CONFIG_HAVE_ARCH_TRANSPARENT_HUGEPAGE_PUD).
  - 5/5 1 GiB HugeTLB runtime tests passed on both architectures:
    1) PROT_NONE + FOLL_FORCE read via /proc/self/mem succeeds without
       livelock;
    2) PROT_NONE + non-FOLL_FORCE read (process_vm_readv and pipe write)
       fails with -EFAULT;
    3) UFFD-WP async + FOLL_FORCE|FOLL_WRITE takes a WP fault and clears
       PM_UFFD_WP in /proc/self/pagemap;
    4) UFFD-RWP sync + process_vm_readv delivers UFFD_PAGEFAULT_FLAG_RWP;
    5) UFFD-RWP async + FOLL_FORCE read takes an RWP fault and clears
       PM_UFFD_WP.
  - /proc/sys/kernel/tainted == 0, 0 kernel warnings/bugs.
- Scope limitation: riscv64, powerpc, s390, and loongarch changes were
  verified by static source inspection only (no cross-toolchains for
  those architectures in the test container).

---
Pavee Zheng (5):
      mm/gup, hmm: honor pud_protnone() on huge PUDs
      mm/gup: honor userfaultfd-wp on huge PUDs
      x86/mm: treat PROT_NONE PUD entries as present in pud_present()
      riscv: mm: treat PROT_NONE PUD entries as present in pud_present()
      mm/debug_vm_pgtable: add pud_protnone_tests()

 arch/arm64/include/asm/pgtable.h             |  8 ++++++++
 arch/loongarch/include/asm/pgtable.h         |  5 +++++
 arch/powerpc/include/asm/book3s/64/pgtable.h |  5 +++++
 arch/riscv/include/asm/pgtable-64.h          |  2 +-
 arch/riscv/include/asm/pgtable.h             | 10 ++++++++++
 arch/s390/include/asm/pgtable.h              |  6 ++++++
 arch/x86/include/asm/pgtable.h               | 15 ++++++++++++++-
 include/asm-generic/pgtable_uffd.h           |  5 +++++
 include/linux/pgtable.h                      |  5 +++++
 include/linux/userfaultfd_k.h                | 12 ++++++++++++
 mm/debug_vm_pgtable.c                        | 23 +++++++++++++++++++++++
 mm/gup.c                                     | 15 ++++++++++++++-
 mm/hmm.c                                     |  2 +-
 13 files changed, 109 insertions(+), 4 deletions(-)
---
base-commit: e9b6349f5e895c119e05fcb98edcb32bfeef2c53
change-id: 20261221-patch-fix-mm2-pud-hugetlb-gup-a22039dc9398

Best regards,
--  
Pavee Zheng <pavee.zheng@gmail.com>



