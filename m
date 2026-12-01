Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 787A4606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 11:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Q3B7bdun
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdzt85KPjz3cds;
	Tue, 01 Dec 2026 22:58:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::635"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796126288;
	cv=none; b=QMGYD0M180lgvGmT1nOlq9qDKEFtK2jF1id2NoHV1SCouVpm3OT8uUq9jVj5tyBONXJF3L1cgaQnjlPy+E56WRXwDcHZYkLo8OfBCFJ+d7waj628tMuAr+IKho8BZqVayW92/kMfCpw9NSoSaIe1l5mVYuAK5cRTSzHAtS50aCGWGSDtZ7RtayZ8B5O+D/MHwYZslCLjiqZfwazW1dR0+bnCkUvfiakNJmklPmIjIVes7mgKnh+VHLYMl56EOLHB1+cIIf7igg+WJ3Bz4RPA3zoJxFr67/bCTiBwvGhv7q/DOm+l6ZUnIt3Jnk6VE8LWRdz1VIDygOd5YxFLTV//Dw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796126288; c=relaxed/relaxed;
	bh=I3CMpn3687PodNqJlcQjoQF9j31NpjU/Xc19RWnv6l0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=MKoFt71LV9wckpj8K5z0Z3IGyywpipEcHhycQ6smMiWeWBREB6YnxTS5q3UiKbKlL5ojwt0MXksqvAbidOUFgQg7FaSOr+9+WfDQuyUQnFT/iDW1RDs0oG35WZAMPrLql1GtTEfJN9yVPaCVHrPjIZZJ+8b1gGZy4QOyTnVLy6sAsas7n/2zUZgcc4RwfxHoZHGxP5Auj9tckduSwm8Ru4i8hL7yfUXjwGLGYRu5lPH4EVvt6838ZabO5yobtA2VHi85EEZCmAX1iz72imho21djXohcPK0DAPchqP3gNqllycmcucxEUQvEkjtBfRJbyYqflREZgZiaoMjiWkihEw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com; dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Q3B7bdun; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::635; helo=mail-pl1-x635.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org) smtp.mailfrom=bytedance.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Q3B7bdun;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bytedance.com (client-ip=2607:f8b0:4864:20::635; helo=mail-pl1-x635.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x635.google.com (mail-pl1-x635.google.com [IPv6:2607:f8b0:4864:20::635])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdzt80SSNz3cWy
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 22:58:08 +1100 (AEDT)
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f0458cc9easo90428195ad.3
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 03:58:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796126286; x=1796731086; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I3CMpn3687PodNqJlcQjoQF9j31NpjU/Xc19RWnv6l0=;
        b=Q3B7bdung1/RDUHV4I+1yB2y67NW2qVZ5bPlPgh/pvCN5aQII3agDaTgcNkpZPN77D
         eJjQOD78ytgBeb5UbvJc5ZgsMePrE5eW6IZsCX1BOccZtCqKeeWpFcC3o3PIp3BIt/jT
         tMHbD/MYCOp/AVXscbBoO3CiKt/9e5fEddtkRjNuk/+P//J2Q1ZdhVf1Oyy4cg+FAQ1a
         Yfn1viQDydMc+r222FnNauZuojKktyDyTCRvxwSEfdUkgOdXzBXQzfUhTzexk9r1r3NP
         eV3CIVtI46PhOGUqSrRE++lnp81jVJXGWmz7GfqnbWvIVQlaqToPX1GX1j+0O7He/Yix
         XRVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126286; x=1796731086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I3CMpn3687PodNqJlcQjoQF9j31NpjU/Xc19RWnv6l0=;
        b=NO4ny55s/T3BAMwSJXAMN2aEdInxE+cjh4ORM4p5epEeONlHAmhLq+0pLOrcx0Y2Ne
         a6+5CPmbEqo91hylO5cgcKhGlSvWqedDpl3583sbpPEA85gce7L3EwjFbK6tBOVa0is3
         zwFyVEVeE3cMibxVzTakVWHyy7qTz+psT5Svm2Gu2PELSUtl6vDWL158zO7wTjeL3FGM
         CjtitjVp6p+Fv6JZRWRqf9BNNVfje1dCc5m4IT6wYCRU7qNwZ4Jlgc613A322fgqMZDW
         k4tolWN1+WNcy81KYwpJl/++kzD7H008t+WGP+AfoplyITfD5loNmijnV2vRW3iv1z6H
         KRfA==
X-Forwarded-Encrypted: i=1; AL+hErHGrEM0iP4AK5eE/5e9FHuMwJ1ijyFpavBMCG/xby3LHQ9Q2Xm+f8xv6WWqeju6a8I1G2MJ8TwFO+bmGIc=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/i1IY9e6sxqFOTaRIwVR+JqH86un/VVuQCGchBmt1bJLmeVpzJ
	GX3RMkcah/crmtA1m7iRDh3Ju8vB/BuNB3NN/DsINczVSxbjLRVxujm9KOIAA2NVeFwF44AdGIR
	HNVW2f3M=
X-Gm-Gg: AZFdTZdE2TooOBFlr9kFaBXTYlOy00E6kVeJuCaGEqrMhNSfOwcdCyLzYiDl4+s4PFL
	xpqlPEZVsOzHz8sJCNV+17ND6KVXUW+nVOibCjoIKdd1lSajb/yH3APnvShx0QI+Aq868QUFVL1
	ynNf/1JvggfvLahDDY7u11m/u+EGEnEJPQgZhUg5BJBv4FcXf6Hj/bc4QgTACJ50LKpHUiimPFE
	Bo7IsjNKAmTwPjf8nxy6/lnWeplXHpOUsNLBeECZSYXTtz2tHg0kFZYfagjmmQOhXjfdeQSfaHH
	5yLxzP/82YT5EMWXMCmp1rh4Ke0SWkPkkLVkJV/RT43hTJFD4yHj7uqmBLQ45rbQsDlKyn1Aljf
	fntkoMce5teJJMbBkQnmskF/qOtllVOBC1VFTGVT91QbfewnV7WY94ezG8Wbpg+D5OSt0olBJhk
	lrjDyrhB3G9/CzDAMuhLNl8MN5UYQXx8XP+HWWqtB5YROGqpzuMzidXI1G75y7zVCiRV8YGqsPN
	so9+IZnKXneEDCGyezzRr9uFNMcjXKoKO2Mke3PzWSg8ycNcR5QGLngFBam7dWQTXP7R779d1Bb
	RFkqQFu/Fcznm1kkveCrIJWO2NsaSjxKJa/kgJIhJm0aUYAUgbg=
X-Received: by 2002:a17:902:e5c1:b0:2f0:44b2:645c with SMTP id d9443c01a7336-2f044b26739mr382267065ad.2.1796126285996;
        Tue, 01 Dec 2026 03:58:05 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm145746915ad.69.2026.12.01.03.58.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:58:05 -0800 (PST)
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
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH 4/7] mm/sparse-vmemmap: support PMD mappings spanning sections
Date: Tue,  1 Dec 2026 19:56:48 +0800
Message-ID: <20261201115651.3400202-5-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201115651.3400202-1-songmuchun@bytedance.com>
References: <20261201115651.3400202-1-songmuchun@bytedance.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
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
---
 mm/sparse-vmemmap.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 6ec0cac8eab6..6aeb55c38525 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -460,7 +460,7 @@ int __meminit vmemmap_populate_hugepages(unsigned long start, unsigned long end,
 
 	for (addr = start; addr < end; addr = next) {
 		unsigned long pfn = page_to_pfn((struct page *)addr);
-		const struct mem_section *ms = __pfn_to_section(pfn);
+		struct mem_section *ms = __pfn_to_section(pfn);
 
 		pgd = pgd_offset_k(addr);
 		p4d = vmemmap_pgd_populate(pgd, addr, node);
@@ -493,8 +493,23 @@ int __meminit vmemmap_populate_hugepages(unsigned long start, unsigned long end,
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


