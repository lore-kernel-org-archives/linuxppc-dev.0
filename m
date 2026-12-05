Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1826606A337
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 03:27:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=jullKKpH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhDLp2lksz2yLY;
	Sat, 05 Dec 2026 14:27:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796441234;
	cv=none; b=Hp16kyOpfOuKlDsgtnbmGTspXrIyiyr4R0LW5QC9X3QGuhJdsiMsQfuBk1cZFurX4oeK8ZyxIdHarOES+mg+2fqF/NvXuwPLwOqk+5kq9B6jEfWwjTYhsBj4hyoaeWaWWNcz9vEUr4qA9IqvQosTxMrwXfGFsMXtcpvejWiaymMFyMPYp38TUykO3oXXb4fQH20DxWgbxxQrWU1o7H/I2fGTefEM53HvAwiWo/LljwOB9SujCurz/vBBjE/9SR7vHv5gsn9w8FLBVgAholHI4cB7n+hTl8MF5+Zpm2TD0bpZ5kuil4Vd6HYaa0QwiqceaQHI/742Z8MZoscgwvdP/w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796441234; c=relaxed/relaxed;
	bh=jxvPxTLRjF5GbnEg1pR24BFhzhOpLBoRBU3Xue2D5wY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=VYw8kH4/llc4qa0HziITBU5QzP7EViF0say+ZYSa78rzJ7z+fuEy7hfEbSzEAQCxjFECltZziy5hcKiaR1VDV8MeoMDEGxSz1chAwPKlX+QZLxdj0q9xnGZo/j5WJbYWzAdnwbcXV56oQJPT+chQqJHV9VoTshOYBaYCfVDJt7p42OXsRelWLegiqg3gAs+KCOVoj6m14XZvd11jcxl//3wydhpxd2ysupwznKiT/PHqmEd4J85kZBCk41AY82V34BylTaxsze6J8r+dIogd9xn9Iks6kjb8VuKOPhZiy9A9x3EhmcmxrNF2F9DAlWyn16pj3PEPvoQClzS5joG1sA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com; dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=jullKKpH; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::102a; helo=mail-pj1-x102a.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org) smtp.mailfrom=bytedance.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=jullKKpH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bytedance.com (client-ip=2607:f8b0:4864:20::102a; helo=mail-pj1-x102a.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102a.google.com (mail-pj1-x102a.google.com [IPv6:2607:f8b0:4864:20::102a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhDLn5dRzz2xGr
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 14:27:13 +1100 (AEDT)
Received: by mail-pj1-x102a.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so1068998a91.2
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 19:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796441231; x=1797046031; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jxvPxTLRjF5GbnEg1pR24BFhzhOpLBoRBU3Xue2D5wY=;
        b=jullKKpH1tjryY3EKdNVlP2HKQOLDPTaRBRa/YgrfXMXZ4cbS+a8me/hhNc8vGgJUO
         yTGZvsqjESCMar+uq+tPg56NJStMn+yN3BRfHtMraT6QA27QN6QWEsEZtcadq/5pwoX3
         +saZ8unmTLM9TDx29PKklKYj8OdjL/oczsY9GfHJKJnWclXzGC5w3zDQdoQJ/xHiA+MU
         amFTCzvTUFPdFou5BREMZhPPyaY3My5l90gBJxUZXwT0ZBIJpYx5pk3ClykdTwlOI8f5
         5tSDaee2QeIEbvUc7BzRUyYdDRE72upjWzHYi9jTVwg8Dm/hnXl31UaheaGjnrQt5AA5
         YMCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441231; x=1797046031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jxvPxTLRjF5GbnEg1pR24BFhzhOpLBoRBU3Xue2D5wY=;
        b=GmgZodifobJZPKnUufMXIu0ofuu0MMg0twRZZuScd7EC9MEeTJjYDXiBts3iPgJa8x
         AQ/XcbmRZE+WCXWV3BbaLgj0mzDrP0FIGZA5/Bjh2UpbHid4K7Hs6z2+etmyL1YRH/Qh
         HC8oSStsAa2wOl5q1EYJ5tza3QPZ4wAiBtGVa2EHYqu6R+G7MNua9xQ/zrhvSgKZjb2l
         bp6QF4XxRiaM/nVEH4wEMRCVh3ie1V2S7Md5GiFKiRmGfhBvHiEPAUBirpt6Q8VTnbEb
         +z3g2wCjiOkDsFfWxOBEsyIYHYD7cuTdjRzTyY6woyWKCj/R6TJyjiw23ry9Va5Jkk7f
         7jdw==
X-Forwarded-Encrypted: i=1; AL+hErGAIZWcDKW6z95731dgCeZXjpcA1TeZm22Yz07N13tcnmUniozrSH/roZonD3PMbopdwgJAXJbAJ1lsDR8=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGy93uJj9SBsfwPnhp+XFOnjd5aXug4R47ES9JIl2ElOZqbtehh
	IPY3FoNHNTsk/4pmi4aomJ67QZ14xlZTP0TwmehFnZtY0ZmkWbGpGDC83KPZ8WqkDXA=
X-Gm-Gg: AZFdTZfW+Pw5g1zY79eCa/DFddqp7GGXVTrou38ww7tYUA5w+0mzalVGSSjmXx6KlI9
	jzkdb9JwwcdZJNV/JqhdOsTIzJTo6x2MRIwsh6KHdaJpavHkBB1AY46SrKihBUblmUf+Ng8PQyT
	/4DNtFdf6f63XSTWiYuYDicWXmu8F2ZE8PpIFrH7LPTaYYxuzLicyGnTMDnyXuNEhzmTfNFlO5o
	Ualv4qpN1OuS6m+Ayk69A/rsUQANt9n5SkopJpfc/UoHMoE+8YEGaLh39PVE50P0haqLITQhS2A
	ELpXeaEcNjO/vcfjac0DQlSfbidR5gBBAyU4+n+Rcy8kCj2vWV/aXsSSZgtzf0kSPIquTz2ZRlE
	fsghFu0+CkmjdmBxCv1skGZUc1dpz1kBK7/Hf2V+5zeM1yI8hNzLi3ReTrqFa6gVmOfASuXgLIZ
	Iv7ki8SU5d/HcjLvTYL8o7tfQT7TCdPeX+Hi6B/cis9wSff0ogIYt8HLrZSWzVxuROPB6YVkN85
	LB36bnXwTrM7v8WO9qyKQyXp1HGwdobv7H7t+fEBfzyXePVsJ+qqWBF9PdgxuJDtgOypJODXZNr
	rWmcfPCf+oW/bNUewppwJ6I8D79DntziT/FQA3bWlwHXVYiuolDnH2c=
X-Received: by 2002:a17:90b:590f:b0:3ad:ce34:f63c with SMTP id 98e67ed59e1d1-3b5e067d7b4mr3407971a91.30.1796441231432;
        Fri, 04 Dec 2026 19:27:11 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:6900:bdaf:c63b:725e:ac60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm12774893a91.3.2026.12.04.19.27.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 19:27:11 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org,
	Muchun Song <songmuchun@bytedance.com>,
	Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 4/7] mm/sparse-vmemmap: support PMD mappings spanning sections
Date: Sat,  5 Dec 2026 11:26:24 +0800
Message-ID: <20261205032627.4745-5-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205032627.4745-1-songmuchun@bytedance.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some architectures can use a PMD-sized vmemmap mapping that covers the
vmemmap space for more than one sparsemem section.  When such a mapping
is created for one section, a later HVO-capable section covered by the
same PMD can find the PMD mapping already populated.

That PMD entry is ordinary vmemmap backing, not an HVO-specific mapping
for this section.  So mark the section as not HVO-enabled.

An existing PMD mapping can be reused only if it came from ordinary
vmemmap population for a neighboring section in the same PMD-sized
vmemmap range.  If the naturally aligned HVO-capable compound page spans
that whole range, the mapping must have been left behind by an earlier
removal path, so warn and fail instead.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
---
v2:
- Collect Reviewed-by from Chris Down and Lance Yang
---
 mm/sparse-vmemmap.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 9bcde4f69523..2dc0b3533c3e 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -459,7 +459,7 @@ int __meminit vmemmap_populate_hugepages(unsigned long start, unsigned long end,
 
 	for (addr = start; addr < end; addr = next) {
 		unsigned long pfn = page_to_pfn((struct page *)addr);
-		const struct mem_section *ms = __pfn_to_section(pfn);
+		struct mem_section *ms = __pfn_to_section(pfn);
 
 		pgd = pgd_offset_k(addr);
 		p4d = vmemmap_pgd_populate(pgd, addr, node);
@@ -492,8 +492,23 @@ int __meminit vmemmap_populate_hugepages(unsigned long start, unsigned long end,
 				return -ENOMEM;
 			}
 		} else if (vmemmap_check_pmd(pmd, node, addr, next)) {
-			if (WARN_ON_ONCE(section_vmemmap_optimizable(ms)))
+			unsigned long nr_pages = 1UL << section_compound_order(ms);
+
+			/*
+			 * A naturally aligned HVO compound page covering a full
+			 * PMD-sized vmemmap range cannot share that range with
+			 * a neighboring section. An existing PMD mapping is
+			 * therefore unexpected.
+			 */
+			if (WARN_ON_ONCE(nr_pages >= PMD_SIZE / sizeof(struct page)))
 				return -EOPNOTSUPP;
+
+			/*
+			 * A PMD mapping from a neighboring section may also cover
+			 * this section. Reuse its ordinary vmemmap backing and
+			 * disable HVO.
+			 */
+			section_set_compound_order(ms, 0);
 			continue;
 		}
 		if (vmemmap_populate_basepages(addr, next, node, altmap))
-- 
2.54.0


