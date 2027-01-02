Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D80D606A31F
	for <linuxppc-dev@archiver.kernel.org>; Sat,  2 Jan 2027 05:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tK70zV/f
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k1TFS2Dhyz2ygL;
	Sat, 02 Jan 2027 16:07:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1229"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798866444;
	cv=none; b=gPuvRrNylcwy8cz8oNTMZiF+eJ2nbNiFDHJevTlQKYmE96qRSmlDgBk5RT8bTTfisuYCVQPiFsMOVCyji/CIlrnlPX0wBcgo1O47YnuiIYAxU4KhY4fdcvnS+fQN340ZkHOUv3GBULUJKFmYU1msV+WAzuUUPxI4QPVya4LkRNRO7cmjj4nP/GF3/3Mqu0ijyno9aNvovIKiQfNOzq/uSa0N+B6mxiBSIak2r5c/ELRmoXgkf5zASm9pKVE0bL/1bX/kcGBbHQ0aEJ03Zw3HZ/8MouXVWJVbf+b5+jeXCdsjwGlp4oDBfkJW7zDOwdwrRmz2ajIRdBde27st4NRpTg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798866444; c=relaxed/relaxed;
	bh=OPWWhZTZnmGMhu0YDuJVgm8N97L5OQ4MiMvI3NiWCIM=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=AI8qRfls1o6C1c118ZS0gcA7r4i08Y1JMrM0hDnSaLg8RdbUOO8AwMX0FHL2eQg5CacRo837X1mez91CpxjUMkWpT9X4rbYkvTYpcGbjz91XL7arQfH29Oj2nZyu13cPFP3ROfAIHNlx2odWTM+/6mmHBAZMquAJIeJYMUE67If5+6ndElKVsy5eHBUYFnYrxJqflKy/aOKvERqiZuKF1rLigrd+D14z1/XnyUTUIwt/2rIO7lvCx8ZF8Fi9JP125RSusVPjWxAt/sFA/Podm85+SwmsnD0nEgz+Alxfs/or2qan521tBm+NsDr5Ugse3BKh2uNKI6p38b7o95rm0w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tK70zV/f; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1229; helo=mail-dl1-x1229.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tK70zV/f;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1229; helo=mail-dl1-x1229.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1229.google.com (mail-dl1-x1229.google.com [IPv6:2607:f8b0:4864:20::1229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k1TFR2wr4z2yQJ
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 02 Jan 2027 16:07:23 +1100 (AEDT)
Received: by mail-dl1-x1229.google.com with SMTP id a92af1059eb24-1e1a25c75d3so2721107c88.1
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 01 Jan 2027 21:07:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798866439; x=1799471239; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=OPWWhZTZnmGMhu0YDuJVgm8N97L5OQ4MiMvI3NiWCIM=;
        b=tK70zV/fkrK2kQhQcCJO9TViCsU0aZXZmOfl+xakcsXrAjTs7qNGsCcqpUWjBlBTD0
         tqbqdPSwJ17jCVrmdvRMcmaX4PxWUoqLETp/LjUuPP+DHv0wobcdVNT33m6MOznjdp6z
         yY7hg4WMjlcz+G+Vm+kfbJ4EAVTUzG3VrrF/JlejWRDUcuQhryVVM34YVH/BN5ZTLGUX
         JlFaTq690gPfMs+ro6Ck96AL+0icQcgjDiEFNxUucm5IeaTlwPDn5X+FUQb7n95pez9r
         ZLKLfcTGOlokDtmNJCAzywo1MZxD0GSc3D4+AUWtfmjHC+UlVaWTi2NML247f2SEJvka
         kvdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798866439; x=1799471239;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OPWWhZTZnmGMhu0YDuJVgm8N97L5OQ4MiMvI3NiWCIM=;
        b=znC1EJSEXBLg/C6y1QX00jOCS1XQuGNujlqiVombHCgkEXDNIuCOPZwdZt39sK89pH
         dVqAOp2n+/Q9i7a4cIekI2vWMGvJxSZYQ/htkXoCYsFCTbxdFk2WDhGuCk5tcCEreB+9
         a7kZgkom6H9Yp6BRXkdMrzcwnoLdrGOJ/a+QwnbYChCrO25fBSf/3jzPTD/hIAQOgNE+
         +GdnXeZma+qLb4k9XxxejydKubeF1bgsuWSHW1ahIoQjRIPojpanQA8G5rPgIHRITA0x
         cwrps3tecaOyfzRqISNoqsxdSIBROO6wszZF5IG085fCnOD7VGsCJaMrWMsRsi/UgAal
         Lfgg==
X-Forwarded-Encrypted: i=1; AL+hErFvXHIWAfrKi4y9LIh/JwHxW+v3Vg8Zmxc9Qzc9E3kgOT3k7UI8YvbZn9FopoPiGBjds6Q6uGHuyCnZo/Q=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHtxM3Qy3X/jGBdSpXV3Tvbo7UN5shSTxNQOkEAX7axp8AV2Gju
	6PmXORe04wwXLlnFQYKNBAcRxpk23I9co6tYqEmFltPXtLs4tPmZPLIX
X-Gm-Gg: AZFdTZeOqEWs9/Vf5dAkKvaGDXI/YMEWuBwXyCdPPuwmja67fRCDrqzJEfCZRUngQ+7
	J8RSd4LicNC+jJ0ZNnJCxxIv0lZ+3+4WpKtpjnnUWMsGDPYuTpif+kznGtU0W9Txjf0LOM7jgN2
	pfpRtEJ69p6p9VsGozbu+A5Uq2Tefph7fWwIr9AytrQoqt68HW+2AislVq2KGnzOYvdXy31XGp6
	LIV7zqOjWb3GwhRgBBLezMFVJoL9ftc2UTcJebaNpOw3lnK2+ooJSi2O2SU777MgN5qWJtO3xxF
	uIhv2B+WwJCJ5oNbUICoubEB7VdLM5N5h09gEiawMJu6CzjFozfY70axI79FeZ8IUI1Ij0HMi4g
	f25cws9yaKDFEw+wSeVbsoIQytyuO8tJZFa99bJZelFDS03wuRYofOkU4dbbklrUozrvxv4Nr4n
	GpfcYl8+NPvbsCxu4wFC9PEzWgXxvk4/LslTdf+1f4bwgYkjQfzHSECRGFS7ksVAjq/vfHsYwQJ
	TuIKYgzLwgy4Hh22NuNG0XpHINJcN/2hNzG8vplIrL9ptT7gkBnu3EJ9sG/5mp91QNId7erQr3A
	NqkfQAbP/lzlYqBVgwtLaPlR3QpT9T7i10exAU1CfRf2PlKy
X-Received: by 2002:a05:7301:9f04:b0:389:a368:7ef6 with SMTP id 5a478bee46e88-38b1822f399mr48057969eec.8.1798866438606;
        Fri, 01 Jan 2027 21:07:18 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm92311279eec.29.2027.01.01.21.07.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 21:07:18 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Piotr Kubaj <pkubaj@anongoth.pl>, linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Shrikanth Hegde <sshegde@linux.ibm.com>, Andrew Donnellan <ajd@linux.ibm.com>, Rohan McLure <rmclure@linux.ibm.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] powerpc/64s: page_table_check false positive on PMD-mapped THP
In-Reply-To: <20261224225739.20226@anongoth.pl>
Date: Sat, 02 Jan 2027 10:20:37 +0530
Message-ID: <fqvb2z8i.ritesh.list@gmail.com>
References: <20261224225739.20226@anongoth.pl>
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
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

Piotr Kubaj <pkubaj@anongoth.pl> writes:

> Hi,
>
> with CONFIG_PAGE_TABLE_CHECK enabled on Book3S 64, every path that does
> pmdp_invalidate() followed by set_pmd_at() on a PMD-mapped anonymous THP
> ends in
>
>   kernel BUG at mm/page_table_check.c:83!
>
> which is BUG_ON(atomic_dec_return(&ptc->anon_map_count) < 0) in
> page_table_check_clear(). Nothing is wrong with the page tables: the
> powerpc hooks drop the count for the same mapping twice. One mprotect()
> over a THP by an unprivileged process is enough, and with NUMA balancing
> it happens without anybody asking for it.
>
> Where I saw it
> --------------
>
> Talos II (2x POWER9, PowerNV, radix, 4K pages) running Gentoo's 7.4.0
> kernel, built with GCC 16.2.1, with
>
>   CONFIG_PAGE_TABLE_CHECK=y
>   CONFIG_PAGE_TABLE_CHECK_ENFORCED=y
>   CONFIG_TRANSPARENT_HUGEPAGE_ALWAYS=y
>   CONFIG_NUMA_BALANCING=y
>   CONFIG_NUMA_BALANCING_DEFAULT_ENABLED=y
>   # CONFIG_HUGETLB_PAGE is not set
>
> There it fired from NUMA balancing in an ordinary process (vim). Note
> the [#3]: it was not the first oops of that boot.
>
>   kernel BUG at mm/page_table_check.c:83!
>   Oops: Exception in kernel mode, sig: 5 [#3]
>   LE PAGE_SIZE=4K MMU=Radix  SMP NR_CPUS=176 NUMA PowerNV
>   CPU: 161 UID: 1000 PID: 19009 Comm: vim Tainted: G      D         T   7.4.0-gentoo #2 PREEMPTLAZY
>   Tainted: [D]=DIE, [T]=RANDSTRUCT
>   Hardware name: T2P9D01 REV 1.01 POWER9 (raw) 0x4e1202 opal:skiboot-ecb1dc7 PowerNV
>   NIP:  c0000000004ecf68 LR: c0000000004ecefc CTR: 0000000000000000
>   REGS: c00000008e60b4e0 TRAP: 0700   Tainted: G      D         T    (7.4.0-gentoo)
>   MSR:  9000000000029033 <SF,HV,EE,ME,IR,DR,RI,LE>  CR: 24424802  XER: 00000000
>   CFAR: c0000000004ec99c IRQMASK: 0
>   GPR00: c0000000004ede84 c00000008e60b780 c000000002664a00 c00000000465d000
>   GPR04: 000000000009fc00 c000000003c255b0 c000000050d00080 c00000000392f728
>   GPR08: ffffffffffffffff 0000000000000001 000000000009fa01 0000000000002000
>   GPR12: 00003610421bc000 c000005ffffd2100 0000361042400000 c00c0000026efec0
>   GPR16: bfffffffffff1fee 0000361042200000 8000000000000100 c00000008e60bb30
>   GPR20: c000000072577d80 c0000000ae62c208 c000000002626ca0 8603a09f000000c0
>   GPR24: 0000000000000009 8003a09f000000c0 0000361042200000 c000000003c25648
>   GPR28: 0000000000000001 c0000000779e1a00 c000000060701090 0000000000000001
>   NIP [c0000000004ecf68] page_table_check_clear+0x1f8/0x3e0
>   LR [c0000000004ecefc] page_table_check_clear+0x18c/0x3e0
>   Call Trace:
>   [c00000008e60b780] [c00000008e60b7c0] 0xc00000008e60b7c0 (unreliable)
>   [c00000008e60b7c0] [c0000000004ede84] __page_table_check_pmds_set+0xb4/0x300
>   [c00000008e60b830] [c000000000054728] set_pmd_at+0x68/0xb0
>   [c00000008e60b870] [c0000000004c5d80] change_huge_pmd+0x310/0x5c0
>   [c00000008e60b8f0] [c00000000043f4fc] change_protection+0x16cc/0x1fa0
>   [c00000008e60bb00] [c0000000004a4214] change_prot_numa+0x74/0x180
>   [c00000008e60bbd0] [c000000000183c8c] task_numa_work+0x4dc/0x7a0
>   [c00000008e60bd10] [c000000000157ce4] task_work_run+0xa4/0x120
>   [c00000008e60bd50] [c000000001d743f4] irqentry_exit+0x504/0x9e0
>   [c00000008e60bdf0] [c00000000001e61c] timer_interrupt+0x19c/0x2b0
>   [c00000008e60be50] [c00000000000a03c] decrementer_common_virt+0x28c/0x290
>   ---- interrupt: 900 at 0x1090ca6016e0
>   [user-mode registers trimmed]
>   Code: 39090004 41920194 81090004 7d0807b4 0b080000 7c0004ac 7d004828 3108ffff 7d00492d 40c2fff4 7c0004ac 79090fe2 <0b090000> 7faa2040 71490fff 419e002c
>
> GPR08 is anon_map_count after the decrement (-1).
>
> Reproducing it
> --------------
>
> It reproduces on unmodified v7.4 (kernel.org tarball, cross-built with
> GCC 16.2.0) under QEMU 10.2.3: -M pseries -cpu power9, TCG, 2 CPUs on 2
> NUMA nodes, radix, 4K pages, and the same six options as above. The
> program at the end of this mail does it with one mprotect():
>
>   kernel BUG at mm/page_table_check.c:83!
>   Oops: Exception in kernel mode, sig: 5 [#1]
>   LE PAGE_SIZE=4K MMU=Radix  SMP NR_CPUS=2048 NUMA pSeries
>   CPU: 0 UID: 0 PID: 47 Comm: repro Not tainted 7.4.0 #2 PREEMPT(lazy)
>   Hardware name: IBM pSeries (emulated by qemu) POWER9 (architected) 0x4e1202 0xf000005 of:SLOF,HEAD pSeries
>   NIP [c000000000319568] page_table_check_clear+0x1d8/0x370
>   LR [c0000000003194fc] page_table_check_clear+0x16c/0x370
>   Call Trace:
>   [c00000000367f850] [c00000000367f8a0] 0xc00000000367f8a0 (unreliable)
>   [c00000000367f8a0] [c00000000031a1b4] __page_table_check_pmds_set+0xa4/0x2c0
>   [c00000000367f900] [c000000000068c48] set_pmd_at+0x48/0x80
>   [c00000000367f940] [c0000000002f7f10] change_huge_pmd+0x2f0/0x590
>   [c00000000367f9c0] [c000000000290bec] change_protection+0x174c/0x1f40
>   [c00000000367fbc0] [c000000000291550] mprotect_fixup+0x170/0x4b0
>   [c00000000367fc70] [c000000000291c5c] do_mprotect_pkey+0x3cc/0x570
>   [c00000000367fde0] [c000000000291e28] sys_mprotect+0x28/0x40
>   [c00000000367fe00] [c000000000028d50] system_call_exception+0x250/0x430
>   [c00000000367fe50] [c00000000000d2a0] system_call_common+0x160/0x2c4
>
> The same BUG, with the same three innermost frames, comes from three
> callers in mm/huge_memory.c. I triggered each of them under QEMU:
>
>   change_huge_pmd()          mprotect() covering the whole THP
>   change_huge_pmd()          NUMA balancing (task_numa_work ->
>                              change_prot_numa), same trace as on the
>                              Talos
>   madvise_free_huge_pmd()    madvise(MADV_FREE) on the THP
>   set_pmd_migration_entry()  mbind(MPOL_MF_MOVE) of the THP
>
> PMD splits (partial mprotect() and munmap()), fork() with COW and
> mremap() of a THP do not trigger it.
>
> The BUG fires with the PMD lock held, and in the mprotect() case with
> mmap_lock held for write, so the killed task does not go away. Under
> QEMU it blocked for good in do_exit() -> acct_collect() -> down_read(),
> and RCU stall warnings for it started 21 seconds later.
>
> Cause
> -----
>
> 641d47d4c963 ("powerpc/mm: support page table check") added a clear hook
> to pmdp_invalidate() in arch/powerpc/mm/book3s64/pgtable.c:
>
> 	old_pmd = __pmd(pmd_hugepage_update(vma->vm_mm, address, pmdp, _PAGE_PRESENT, _PAGE_INVALID));
> 	flush_pmd_tlb_range(vma, address, address + HPAGE_PMD_SIZE);
> 	page_table_check_pmd_clear(vma->vm_mm, address, old_pmd);
>
> That is the first decrement (1 -> 0 for a THP mapped once). The callers
> listed above then install the new entry with set_pmd_at(), and
> __page_table_check_pmds_set() starts by clearing whatever is in the PMD
> at that moment:
>
> 	for (i = 0; i < nr; i++)
> 		__page_table_check_pmd_clear(mm, addr + PMD_SIZE * i, *(pmdp + i));
>
> What is in the PMD is the entry pmdp_invalidate() left there:
> _PAGE_PRESENT clear, _PAGE_INVALID set, _PAGE_PTE still set. Since
> 2f5e576598c9 ("powerpc/mm: implement *_user_accessible_page() for ptes")
> the Book3S 64 helpers are
>
> 	static inline bool pte_user_accessible_page(struct mm_struct *mm, unsigned long addr, pte_t pte)
> 	{
> 		return pte_present(pte) && pte_user(pte);
> 	}
>
> 	static inline bool pmd_user_accessible_page(struct mm_struct *mm, unsigned long addr, pmd_t pmd)
> 	{
> 		return pmd_leaf(pmd) && pte_user_accessible_page(mm, addr, pmd_pte(pmd));
> 	}
>
> and pte_present() is true for _PAGE_INVALID | _PAGE_PTE on purpose. So
> the invalidated PMD still counts as a user mapping, the count is
> dropped a second time (0 -> -1), and the BUG_ON fires.
>
> x86 and arm64 have the same shape: their pmdp_invalidate() goes through
> pmdp_establish(), which calls page_table_check_pmd_set(). But their
> pmd_user_accessible_page() tests the hardware valid bit (_PAGE_PRESENT
> on x86, pmd_valid() on arm64), which the invalidation clears, so the
> clear in set_pmd_at() sees nothing to drop.
>
> Both commits are in v7.0, so I expect 7.0 to 7.3 to behave the same,
> but I only tested v7.4. Mainline as of 2026-12-24 has the same code in
> these functions.
>
> Not tested: the hash MMU, 64K pages, and PUD-sized mappings.
> pudp_invalidate() got the same hook, and change_huge_pud() does
> pudp_invalidate() + set_pud_at(), so I would expect the same there.
>
> This probably went unnoticed because ARCH_SUPPORTS_PAGE_TABLE_CHECK is
> only selected if !HUGETLB_PAGE, which rules out most distribution
> configs.
>
> Possible fix
> ------------
>
> Making the Book3S 64 helper test the hardware valid bit, as x86 and
> arm64 do, fixes it for me:
>
> --- a/arch/powerpc/include/asm/book3s/64/pgtable.h
> +++ b/arch/powerpc/include/asm/book3s/64/pgtable.h
> @@ -551,7 +551,12 @@
>
>  static inline bool pte_user_accessible_page(struct mm_struct *mm, unsigned long addr, pte_t pte)
>  {
> -	return pte_present(pte) && pte_user(pte);
> +	/*
> +	 * An entry that pmdp_invalidate() and friends have marked
> +	 * _PAGE_INVALID is still pte_present(), but it is no longer a
> +	 * translation the MMU can use.
> +	 */
> +	return pte_hw_valid(pte) && pte_user(pte);
>  }
>
>  /*
>
> With this on top of v7.4, in the same QEMU setup, the reproducer passes
> in both modes, and so do:
>
>   - mprotect() of a whole THP to PROT_READ, PROT_NONE and back, three
>     rounds, then MADV_FREE and munmap()
>   - partial mprotect() and partial munmap() (thp_split_pmd 2)
>   - fork() with COW in the child and in the parent
>   - mremap() of the THP
>   - mbind(MPOL_MF_MOVE) to the other node and back
>     (thp_migration_success 2)
>   - 25 seconds of NUMA balancing on a THP (numa_huge_pte_updates 11)
>
> There was no BUG or WARNING, and all THPs were freed at exit without
> __page_table_check_zero() complaining about a leftover count.
>
> That is all the testing it has had: QEMU TCG, pseries, radix, 4K pages.
> It has not been run on real hardware, on hash, with 64K pages or with
> PUD mappings. I do not expect a change at the PTE level, because
> ptep_modify_prot_start() is not hooked and ptep_modify_prot_commit()
> uses set_pte_at_unchecked(), but I may be missing a path. Please treat
> it as a suggestion rather than a patch.
>
> Tooling note
> ------------
>
> Per Documentation/process/generated-content.rst: I used an AI assistant
> (Claude Fable 5.2, in Claude Code) to analyse the oops, to write the
> reproducer and the change above, and to run the QEMU tests. This text
> was drafted with it as well. The Talos II oops is from my own machine.
>
> Reproducer
> ----------
>
> gcc -O2 -o thp-ptc-repro thp-ptc-repro.c; run it without arguments for
> the mprotect() path, or with "madvfree" for the MADV_FREE path.
>
> // SPDX-License-Identifier: GPL-2.0
> /*
>  * powerpc Book3S 64 (radix): page_table_check BUG on a PMD-mapped
>  * anonymous THP.
>  *
>  *   ./thp-ptc-repro            mprotect() the whole THP   -> change_huge_pmd()
>  *   ./thp-ptc-repro madvfree   madvise(MADV_FREE) the THP -> madvise_free_huge_pmd()
>  *
>  * Needs CONFIG_PAGE_TABLE_CHECK=y (and page_table_check=on unless
>  * CONFIG_PAGE_TABLE_CHECK_ENFORCED=y) and transparent hugepages enabled.
>  */
> #include <stdio.h>
> #include <string.h>
> #include <sys/mman.h>
>
> #define THP_SIZE	(2UL << 20)
>
> int main(int argc, char **argv)
> {
> 	char *map, *thp;
>
> 	map = mmap(NULL, 2 * THP_SIZE, PROT_READ | PROT_WRITE,
> 		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
> 	if (map == MAP_FAILED) {
> 		perror("mmap");
> 		return 1;
> 	}
> 	thp = (char *)(((unsigned long)map + THP_SIZE - 1) & ~(THP_SIZE - 1));
>
> 	if (madvise(thp, THP_SIZE, MADV_HUGEPAGE))
> 		perror("madvise(MADV_HUGEPAGE)");
> 	memset(thp, 0x5a, THP_SIZE);	/* fault in one PMD-mapped THP */
>
> 	if (argc > 1 && !strcmp(argv[1], "madvfree")) {
> 		if (madvise(thp, THP_SIZE, MADV_FREE))
> 			perror("madvise(MADV_FREE)");
> 	} else {
> 		if (mprotect(thp, THP_SIZE, PROT_READ))
> 			perror("mprotect");
> 	}
>
> 	puts("no BUG");
> 	return 0;
> }
>

Hi Pitor,

Thanks for reporting the issue. Could you test your reproducer with this
fix [1]? I have already reviewed that change and IMO is good to be
picked up.

[1]: https://lore.kernel.org/all/20261207-anon_vma_uaf_fix-v3-2-1f2bc85c5583@nvidia.com/

As for your suggestion and the Pasha's fix - I think we should first get
the above fix [1] merged, since it fixes the PMD THP issue at the correct
place. There is some more cleanup work needed in powerpc's PTC code
which I am currently working on as we speak. I will come back to your
suggestion/Pash's fix once that series is ready.

-ritesh



