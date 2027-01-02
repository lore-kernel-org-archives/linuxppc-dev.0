Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D3D606A683
	for <linuxppc-dev@archiver.kernel.org>; Sat,  2 Jan 2027 07:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=ZvMpeS+W
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k1XXp0qW4z2yCP;
	Sat, 02 Jan 2027 18:35:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798875354;
	cv=none; b=al9gzi5LAQrLHf8nRmLfJprypXwxd10zBKiUF5RnB2lGKPsdjjvgLxjHEo3JRNohXVQ4CffepIWWzxJeYFC0DmTi64HBFKaMbzxEJTsNjzfyVaVbGpWECmGHbwABpWfRbyLskwHAj+c/wkGraXlhQvh+5AfrCXcSjnBMqC+qBensXrQdNqNUlhAXIyCY94w3YeqDen/dGUfLGRzMa8iGLHwn/vNXhQ/rCUH41qBBCfsmuIqkL6Ske/8XZiEvxX0wPWSK5oBH8qdfJ8SSVGa/+zEMzcujc8Ok4cn1bZ66uLcKEkzu0AyKau2zsFyphrsbYWBOVO+ibo/r70ULvFl+zg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798875354; c=relaxed/relaxed;
	bh=QfYhAI+j+eo69YkKwuzXpsTyx19RqKQt9y4tiFQcKDk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=A+G9PItYcHEndZuM9cwKu8rSez8k1uEVReHQggtjWHuzjbv/zkJO+Wc6PXpgjlHV3BCRtyAxUAV8qskuJd1CB2vIVCt0h/SIawocSK/YvXnhzL5eas83TsTupaTaobXvPrqs2bm2Z/dEzh7OGcO2PHMQb1R2jH92nv0J0DglDOeAtnzo61yHgQQvmizyuDhcjfjJ6al2l6l8zMt9UViu5oeylVcqej2HArD1x1SfvAaYd0jPrQG0t7PtHe+kpT7eW7Kqkglj3jD6H6wvv/12I7nS22pqzrzgj075A00MK/Ez2VzW2xm/4pRnD9KFr1hoUjFg0ZOQ0QABOHw0ctQrWw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au; dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=ZvMpeS+W; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::132a; helo=mail-dy1-x132a.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org) smtp.mailfrom=tle.id.au
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=ZvMpeS+W;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=tle.id.au (client-ip=2607:f8b0:4864:20::132a; helo=mail-dy1-x132a.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132a.google.com (mail-dy1-x132a.google.com [IPv6:2607:f8b0:4864:20::132a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k1XXn1LFyz2y8p
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 02 Jan 2027 18:35:53 +1100 (AEDT)
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-38d03109f4cso1101896eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 01 Jan 2027 23:35:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798875351; x=1799480151; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QfYhAI+j+eo69YkKwuzXpsTyx19RqKQt9y4tiFQcKDk=;
        b=ZvMpeS+WXOEA1CILc/xzkGxY1FHQH5togpLRVTnfbkiA8gjpZajEnIiAl0tLIrIIOE
         6aJHQDAw7GsPcofVEwjFyia9B+08gj5I81FWJkrDkM9l93FjPiAnDwkdCZ3uk0TCdqI5
         9Mtg+yrU7QImkmVeX4skPREKw4iNbuGg2moTz/exzJZuqehIHi+mLyux5ha/AkrrdLWt
         FpfwYtk31ap9T6L42Vz6chPsPK23O5OjD6tOJn1Makscm1cciKg8BOtAkWr4qk7IBlbK
         8zh9+GW5vAQcxog5PYy8Tv6LwQXUP2I8K+izu4hcSbfzdyy+aOYafxcgkQLTg6xPq2Br
         JILg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798875351; x=1799480151;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QfYhAI+j+eo69YkKwuzXpsTyx19RqKQt9y4tiFQcKDk=;
        b=qmr3NwQvMZn+R9tCd7DKKsS7MWO7vfztlr7e/pbidCtDq1+RSwhND047VjiYP4DEFU
         xuSjM5A9x82t+f85D0Q5pkCPOXDgcih3uADZHDTET/JPVnlRbQpFnMFpMYHPF3vuIvXn
         pWZrUbWW0HsHxjIeX1U1VykUoUJshUnEq5argaOPeTdozcZI09xhJpPROOdGZ/JuV87/
         cPDmgY0pouXHcv4pN6CJl5+I8b/uvG9Td0z6ohEsG8H5tvy9nFkfglgAKYRia1rd5Gm8
         AhSrSLcIvMs3ASX9kOTxP+yu7Mx6Xg4qRmRLpTMteBRx4rxY08L/vF3xmSu/mAi2n7Ep
         GHxw==
X-Gm-Message-State: AB4q+uEYQboJVF7GDJrhfOg1xgzDKPknsTE3jPO3sMJm6EunoJCIXxoT
	4F0/h8eF8fzxBYJKb4fJnt2JjtN3LMgKy64WVYXXGdM0C1DnOD2w/sd5s0yDvMMyip24b+LRtqW
	HonWAMDR3Lw==
X-Gm-Gg: AZFdTZc5mNZEa2eILdvEXmKK2slS7UHbucl6NeGqBiwtIY+RkES3ceKv5aNrMA7gO1L
	SbzaM3xAt1iD5Xe2sLpRovmzKTVWE1dzyLIJ7eJKCennz2jh8UDxQ8DPTf9X/2J+rxw9cqFvYDk
	S0lcPWGZkQvRUU1BqZVpHGl8RB+vHdjpM1B+Yolpo4lQLU72F5Ce+iNAXMDsqjoUCO9WAJpnQwo
	y/To32CXVnBSiiEqYrv5wjt9f6DXBU5Qa/nQyBYBts/c1uytHK1DGK96IhTL4qCFo2GCBVik3cb
	zWqYtr2g06HegMS+xqiHDpnnG4DzqUrsG0RnlJ8uGzmFl5ej37RVD70Ps9PEYdPkfR1Q7pbqHhR
	yKjQeCm82GM4sCVVNF7KUuOUTAPOX1U7DdpvDkol93s6V9/z8QJoy7MY6JfIv+5p3PI5IJ9a+W1
	rXXhkY72XbkdE/m5QdUlhjbNmKmxXQwDUzjKuZfM9eXRfMTS241/ueoHAdKVnz7nQS360nWI8dw
	50Fm+Fal2DPJ9kdIZO4ZZ6jgGS9Rx0C+r5enzHLd9n/KuSpkMCcUN4CTBElu8gmgTv6Q1oOrrQ+
	2UmZbxQUMwjNXwH7qhMgs3sxJa4HYZ/Z0WfK0ozjbltGXz3146aFYMHRjIBPcHG3bQD1J9Aazkb
	fm+JZ9MzF2rytgfGaZMje0YTZ/qFgrqgvvaUV/0gcgUrrtb92iQg700u+zYHXlnj84JBCyB7X3o
	U/22mZPrln9/xox5c=
X-Received: by 2002:a05:7300:80d6:b0:386:8d2:929b with SMTP id 5a478bee46e88-38b1fc8a879mr47398855eec.23.1798875351142;
        Fri, 01 Jan 2027 23:35:51 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-20fc-6b41-4b2f-ea98.sta.dodo.net.au. [2403:4800:34cf:9200:20fc:6b41:4b2f:ea98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm90123891eec.8.2027.01.01.23.35.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 23:35:50 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	linux-pm@vger.kernel.org,
	kasan-dev@googlegroups.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 2/2] powerpc/64s: Tell the hibernation snapshot which pages KFENCE has unmapped
Date: Sat,  2 Jan 2027 18:35:26 +1100
Message-ID: <20270102073526.32191-3-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20270102073526.32191-1-8@tle.id.au>
References: <20270102073526.32191-1-8@tle.id.au>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KFENCE takes pages out of the linear mapping: the guard pages of its pool
for good, and the page of an object from the moment the object is freed.
The hibernation snapshot asks kernel_page_present() before it reads a
page, but that is a stub which returns true, so creating a hibernation
image reads every protected page of the pool. Each read faults, and
KFENCE reports it and gives up the protection of that page:

  BUG: KFENCE: invalid read in copy_data_pages.constprop.0+0x2a0/0x340

  Invalid read at 0x00000000f847fac1:
   copy_data_pages.constprop.0+0x2a0/0x340
   copy_data_pages.constprop.0+0x2e4/0x340
   swsusp_save+0x1ec/0x2d0
   swsusp_arch_suspend+0x98/0xb0
   create_image+0x1b0/0x4f0
   hibernation_snapshot+0x1a0/0x340
   hibernate+0x38c/0x7cc
   state_store+0x84/0x90

With the default pool of 255 objects that is one report for each of its
257 guard pages and one for each freed object that has not been used
again, about 290 for one image in QEMU and 488 on a machine, printed
with interrupts off and one CPU online. Each of them taints the kernel,
and with panic_on_warn the first one is a panic.

Provide kernel_page_present() on 64-bit Book3S. Under radix it walks the
kernel page table. Under hash the linear mapping is not in the Linux
page table, so it reads the slot array that KFENCE already keeps.

The pool is reserved memory, and the snapshot leaves out a reserved page
that is not present, so the protected pages of the pool no longer go
into the image, and nothing has to map them for the copy.

From reading the code, the same now holds under radix for reserved
memory that is not in the linear mapping at all, such as a "no-map"
region, which the snapshot would have read through an address that is
not mapped before; I have not tested that. Under hash such a page is
still reported as present.

debug_pagealloc also takes pages out of the linear mapping, but powerpc
does not allow it together with hibernation, which is the only user of
this function.

32-bit Book3S and 8xx have KFENCE and hibernation too and are left as
they are, with the reports: I have no hibernation test for them.

This is not done in the snapshot code or in KFENCE for all
architectures. Those that select ARCH_HAS_SET_DIRECT_MAP answer the
question from their page tables already. 32-bit ARM has KFENCE and
hibernation without it as well, and so presumably the same reports; I
cannot test it, and a hook in KFENCE for the snapshot to ask would do
for both if that is preferred.

The kernel that loads an image has a pool of its own at the same
address, as far as I can see, and where it copies the image back through
the linear mapping, which is under hash, and under radix without the
series below, a page that the image has and that it has protected
itself would fault there. That is not new, and less likely with this,
since the pages that are protected in the image are no longer copied.
The radix runs below copy in real mode and say nothing about it.

Tested in QEMU (TCG) with KFENCE at its defaults, one hibernation and
resume per kernel, on top of PowerNV hibernation patches that are not
posted yet and the series "powerpc/swsusp: Resume from hibernation in a
radix pseries guest" (20261222230445.35663-1-8@tle.id.au), the kernel
without and with this built from the same tree and configuration.
KFENCE reports while the image is made, without and with:

- pseries guest, radix: 286 and 0
- powernv9, radix: 291 and 0
- powernv9, hash: 294 and 0
- pseries guest, hash: 293 and 0

The first three resume with both kernels, with their devices working.
The hash pseries guest does not resume with either: the kernel that
loads the image reports the same KFENCE address without end. That is
another problem, which this does not address.

On a Blackbird (POWER9, radix, 160 GB), with v7.4 and those patches,
counted on the console: 488 reports for one image without this (211
invalid, 46 out-of-bounds and 231 use-after-free reads), none with it
in four hibernations with a resume in place and three with the machine
powered off. All resume.

arch/powerpc/mm, kernel/power and mm/vmalloc.o build from
ppc64le_defconfig with KFENCE and hibernation each on and off, and with
4K pages, and a kernel without the hash MMU and without hibernation
links. The runs in QEMU were made before find_init_mm_pte() was given
NULL for the size that it is not asked for here.

Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/include/asm/set_memory.h |  9 +++++++++
 arch/powerpc/mm/book3s64/hash_utils.c | 24 ++++++++++++++++++++++++
 arch/powerpc/mm/mmu_decl.h            |  1 +
 arch/powerpc/mm/pageattr.c            | 20 ++++++++++++++++++++
 4 files changed, 54 insertions(+)

diff --git a/arch/powerpc/include/asm/set_memory.h b/arch/powerpc/include/asm/set_memory.h
index 9c8d5747755d..c7ca35a836e4 100644
--- a/arch/powerpc/include/asm/set_memory.h
+++ b/arch/powerpc/include/asm/set_memory.h
@@ -2,6 +2,8 @@
 #ifndef _ASM_POWERPC_SET_MEMORY_H
 #define _ASM_POWERPC_SET_MEMORY_H
 
+#include <linux/types.h>
+
 #define SET_MEMORY_RO	0
 #define SET_MEMORY_RW	1
 #define SET_MEMORY_NX	2
@@ -48,4 +50,11 @@ static inline int __must_check set_memory_rox(unsigned long addr, int numpages)
 }
 #define set_memory_rox set_memory_rox
 
+#ifdef CONFIG_PPC_BOOK3S_64
+struct page;
+
+bool kernel_page_present(struct page *page);
+#define kernel_page_present kernel_page_present
+#endif
+
 #endif
diff --git a/arch/powerpc/mm/book3s64/hash_utils.c b/arch/powerpc/mm/book3s64/hash_utils.c
index 555d79ba18cc..2146794c518e 100644
--- a/arch/powerpc/mm/book3s64/hash_utils.c
+++ b/arch/powerpc/mm/book3s64/hash_utils.c
@@ -507,7 +507,19 @@ static int hash_kfence_map_pages(struct page *page, int numpages, int enable)
 	local_irq_restore(flags);
 	return 0;
 }
+
+static bool hash_kfence_page_present(struct page *page)
+{
+	unsigned long vaddr = (unsigned long)page_address(page);
+	unsigned long lmi = (vaddr - (unsigned long)__kfence_pool) >> PAGE_SHIFT;
+
+	if (lmi >= linear_map_kf_hash_count)
+		return true;
+
+	return linear_map_kf_hash_slots[lmi] & 0x80;
+}
 #else
+static inline bool hash_kfence_page_present(struct page *page) { return true; }
 static inline void hash_kfence_alloc_pool(void) {}
 static inline void hash_kfence_map_pool(void) {}
 static inline void hash_kfence_add_slot(phys_addr_t paddr, int slot) {}
@@ -518,6 +530,18 @@ hash_kfence_map_pages(struct page *page, int numpages, int enable)
 }
 #endif
 
+/*
+ * Is the page mapped in the linear mapping? This is for the hibernation
+ * snapshot, and with hibernation only KFENCE takes pages out of it.
+ */
+bool hash__kernel_page_present(struct page *page)
+{
+	if (is_kfence_address(page_address(page)))
+		return hash_kfence_page_present(page);
+
+	return true;
+}
+
 #if defined(CONFIG_DEBUG_PAGEALLOC) || defined(CONFIG_KFENCE)
 int hash__kernel_map_pages(struct page *page, int numpages, int enable)
 {
diff --git a/arch/powerpc/mm/mmu_decl.h b/arch/powerpc/mm/mmu_decl.h
index b2d1eea09761..4a8e9445b3cb 100644
--- a/arch/powerpc/mm/mmu_decl.h
+++ b/arch/powerpc/mm/mmu_decl.h
@@ -182,3 +182,4 @@ int create_section_mapping(unsigned long start, unsigned long end,
 #endif
 
 int hash__kernel_map_pages(struct page *page, int numpages, int enable);
+bool hash__kernel_page_present(struct page *page);
diff --git a/arch/powerpc/mm/pageattr.c b/arch/powerpc/mm/pageattr.c
index ac22bf28086f..79e72f19ff9c 100644
--- a/arch/powerpc/mm/pageattr.c
+++ b/arch/powerpc/mm/pageattr.c
@@ -13,6 +13,7 @@
 #include <asm/mmu.h>
 #include <asm/page.h>
 #include <asm/pgtable.h>
+#include <asm/pte-walk.h>
 
 #include <mm/mmu_decl.h>
 
@@ -125,3 +126,22 @@ void __kernel_map_pages(struct page *page, int numpages, int enable)
 }
 #endif
 #endif
+
+#ifdef CONFIG_PPC_BOOK3S_64
+/*
+ * Is the page mapped in the linear mapping? The hibernation snapshot asks
+ * before it reads a page.
+ */
+bool kernel_page_present(struct page *page)
+{
+	unsigned long addr = (unsigned long)page_address(page);
+	pte_t *ptep;
+
+	if (!radix_enabled())
+		return hash__kernel_page_present(page);
+
+	ptep = find_init_mm_pte(addr, NULL);
+
+	return ptep && pte_present(ptep_get(ptep));
+}
+#endif
-- 
2.98.0


