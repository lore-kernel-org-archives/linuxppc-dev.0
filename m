Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE0E606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 05:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ePTmMwNa
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq2kV1flZz3cJk;
	Wed, 16 Dec 2026 16:37:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::534"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797399474;
	cv=none; b=PfaWCcRjzCM8xK5pHYIT6cE79GxoJU2RqtGVWn9r7yEYXyc9V23XbSLr5Em5yMVWgKwAFsPYDE9F8/bG9qr3SKPB8SZKJl70MRaudSXWeL6HflP0XhfC1LYwCIM2D9M/Q08IdYaFpZ7JgEk/OT6Jz7Dr+9GviZVPdVCMInBQAV4Sskd0oJBWoUQzV5LvW+MaZI9t0Ne1b4LOiYkZP7CdTFHu3u15NQvbyD724Q3D2cV2JSUvAqVNl7eOmJvx/S4z0b8sULUoFnKVdUizSNAPdL/ne2A7+DhOrbyYu506OK05i4vGqaA5RijlHII82Tmrw9IfxIeFLzTdJboVv8gtDw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797399474; c=relaxed/relaxed;
	bh=gbR+ujrKmWrm70X8Re3SnnS8S/tvRvAtur2j/qOvxNw=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=TAgU5pyjIZ3vdrsJajb0JrtsTIpKTuOVMm9+Z08uUbCSF7OoKQUsEkii/5wp7rjPJJ3FtmKhQtn3D4P+08bKACkXgA5m+b27R2nzf42GwD85STzmvZQwjQ8cySNAhYkDjSDUneLa+uoJ86MPXzGaJmGXjUW6ib3IEoZc4qxNXH9XIwWM66Lxv0FckBPwcbJ+xCGeHYJWOPo3tTqp61fSmnEVvpuK37Ub+OKo/ngBblOSpE2woia/zAZBJ1Zz98j7gLwzGrhKblCXqNOHsXV77ftP2cPh/07qHFj/oVNEJ44JO9pNjo+hHZ8cI33uuhr6oolXWamhHu/U8zGd/wNqtg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ePTmMwNa; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::534; helo=mail-pg1-x534.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ePTmMwNa;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::534; helo=mail-pg1-x534.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x534.google.com (mail-pg1-x534.google.com [IPv6:2607:f8b0:4864:20::534])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq2kS59k0z3cJ9
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 16:37:52 +1100 (AEDT)
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-cded3aee68bso794039a12.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 21:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797399469; x=1798004269; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gbR+ujrKmWrm70X8Re3SnnS8S/tvRvAtur2j/qOvxNw=;
        b=ePTmMwNaWoj9tbl3GVFIRoe8WCQfzUZC0LuVlaz2RPOAHY6HHMvVaPlBVJqbTDZncP
         Sicrvq3Ao808VIbszoETf7JgMVYN6F4qQtQYIaz/66dVvvux/dUM6J3aJRTREVh84FGw
         yzzK+jwUZog4YuwAygcKw3rX0j3Yo0UY8iiPr+0XA4Ll8+4WaozY6KR79ywdsYdW8Btd
         1nxbcxAQ1V2An9/EnLjv9zWyr6OmMR9O7LnNp+yWBN71rQjRU7YSm+8wlGAL9pUfsDEK
         fwcOW63imV86EwqMMucLrbRe6MiaDDriLV0jp46fMdXIBRtKce5CWTj1b40ublxJd+jA
         jImQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399469; x=1798004269;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gbR+ujrKmWrm70X8Re3SnnS8S/tvRvAtur2j/qOvxNw=;
        b=BbiZOVfp3EoByPXFAI/CYfQ0SGbrmHoRdib71DLiR4ULHeRMsSBRSxWYizUCrCeJNC
         C6keX0jahYH5M/MUHH+WSYKBq++iwspIQURnLT6H07hPt5iXpMmapR+BuxXeiN07vE9Z
         ncqFNw3mCAYshDvMEUBsqB7lk5ZWufZflRVVZ9hjTpVJTBeLHcB7ZbS+XXMRVMQruCvX
         0dZ/J3dLLdJKhJ/y3zOy85Cfwwljva/Y9uzwW//Wo00ovVAMf2miqEmV/0V6Rx5czVmb
         IAcOQHHVtWk3hCWzt/zPYPEY+bpCa0xKX+8R0zHe9N48mLNI11Oc5/5o55M+qcGyRuE9
         oPDA==
X-Gm-Message-State: AB4q+uEQtYF1G7Tkscp92BBLgdaTbqGvGBWXY0ia1l6GI6o+ZNXNpcPM
	1clkdzsFW4AHS6wfLEarc49xFQHm2Rg4lUt9skJqPci19qyjKICUExyN8J4Oaw==
X-Gm-Gg: AZFdTZd6WxtzlAHH42OYohqtKjboOtA7U1WgLdpx1AwSsscajUITPydJ0r2uHLgkkJX
	ND5CSk1E3+OzhF8gST3gqQkvqVHDCfcVWd6FCeSYbqcqOM2T1NCFi4OpJqUIavTlI8WfQR6Uz2M
	XeQbVRGvwbBzd0QGE1I3N1tlBdOubzMk3zAO2LUYiEfWzm8Z+4YLux9PoCs6NdJ5Be+e8aAeh4s
	MVoYVXD+k66bZWHr2FlLi286n5Xlh/1vNH6vHfJ/KN1QtADR5wJ7N+AUkTgLDklBxfg1jemTZSN
	tfEO6ybJC/xb7kVdy5OIGLZIOXcFyDnpBpIFDJcfVbezjPbVc3JQg1gdXH8Q2JwDdSRMEeMiSM3
	Da/bB9k/lnBd7tzr6AItTwR7U+D1Ia3tieIAcdTTiP+65fgR2S6G7xOhlT0gPvnYBV+cZ4tmUhX
	5gy5zDy+SbzHlkw7nV7treB6VgPPO7LUQQolYhAViR/BHepJv8eT31vhAbBR+V5HRbXXFT5ZI4x
	lJ6aZoGm0a2WEkBCzDs3N3IDih/j/9wwK+0KRUcXdcy+VnydwzAWV+G++EUpMjPGp9u+CuGnd92
	R05f0PmOqXKFiB1+wCiuSLH85HLDFhrcVZtX7uSmSDOGfQgIuD4/tpelNiARRjynu3L4BhcIKG4
	7
X-Received: by 2002:a05:6300:48:b0:423:d4eb:e777 with SMTP id adf61e73a8af0-4285f3b6253mr797208637.19.1797399469039;
        Tue, 15 Dec 2026 21:37:49 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8eb3dsm1225424a12.27.2026.12.15.21.37.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:37:48 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Muchun Song <muchun.song@linux.dev>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Christophe Leroy <chleroy@kernel.org>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Donet Tom <donettom@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] powerpc/mm/radix: map only the requested vmemmap range with base pages
Date: Wed, 16 Dec 2026 11:07:38 +0530
Message-Id: <5d534d2b735518722e336f2129ba6b0b5412cb6c.1797398758.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Andrew Morton <akpm@linux-foundation.org>

On powerpc64le (radix, 64K pages), a 1G-aligned device DAX namespace
failed to probe after a neighbouring fsdax namespace had its PMD_SIZE
vmemmap allocation fail, and kept failing after the fsdax namespace was
destroyed:

  WARNING: mm/sparse-vmemmap.c:268 at vmemmap_populate_basepages+0x42c/0x680, CPU#7: ndctl/470

If the PMD_SIZE allocation for a vmemmap block fails,
radix__vmemmap_populate() falls back to base pages, starting from the
PMD-aligned address rather than start.  That maps vmemmap pages outside
the requested range.  A later hotplug overlapping that PMD finds PTEs
already present and hits the WARN.  The device DAX namespace then fails to
probe.  Skip addresses below start in the base page loop.

This can also be reproduced with the following sequences
(with -m 2^N + 1G):
  ndctl create-namespace -r region0 -m raw              -s 1280M
  ndctl create-namespace -r region0 -m devdax -M dev -a 2M -s 256M
  ndctl create-namespace -r region0 -m devdax -M mem -a 2M -s 256M
  ndctl destroy-namespace -f namespace0.2
  ndctl destroy-namespace -f namespace0.1
  ndctl destroy-namespace -f namespace0.0
  ndctl create-namespace -r region0 -m devdax -M mem -a 1G # this causes the warn

The rounding came with f5164797284d, before "mm: Generalize HVO vmemmap
population", which makes the left-over entries fatal.

Fixes: f5164797284d ("book3s64/radix : Optimize vmemmap start alignment")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Co-developed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Cc: Donet Tom <donettom@linux.ibm.com>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Aneesh Kumar K.V <aneesh.kumar@linux.ibm.com>
Cc: <stable@vger.kernel.org>
---

Andrew originally reported and submitted the v1 fix. Since v2 addresses
Sashiko's review comments with minor changes, I have retained Andrew as the
original author and added a Co-developed-by tag to allow for further changes
based on review feedback or test results.

I have tested this on both v7.3 and the latest upstream kernel, with no issues
observed so far.

[v1]: https://lore.kernel.org/linuxppc-dev/cb2f9b2d852843179a1abcf644a6caa2.1@linux-foundation.org/

 arch/powerpc/mm/book3s64/radix_pgtable.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/powerpc/mm/book3s64/radix_pgtable.c b/arch/powerpc/mm/book3s64/radix_pgtable.c
index 4dc1e0940e7b..761f6c8a90e3 100644
--- a/arch/powerpc/mm/book3s64/radix_pgtable.c
+++ b/arch/powerpc/mm/book3s64/radix_pgtable.c
@@ -1069,6 +1069,7 @@ int __meminit radix__vmemmap_populate(unsigned long start, unsigned long end, in
 	pmd_t *pmd;
 	pte_t *pte;
 	unsigned long pfn = page_to_pfn((struct page *)start);
+	unsigned long base_start = ALIGN_DOWN(start, PAGE_SIZE);

 	if (vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
 		return vmemmap_populate_hugepages(start, end, node, NULL);
@@ -1148,6 +1149,14 @@ int __meminit radix__vmemmap_populate(unsigned long start, unsigned long end, in
 			continue;
 		}
 base_mapping:
+		/*
+		 * Base pages below the requested range would map the
+		 * vmemmap of other sections and would never be freed,
+		 * so start at the requested range.
+		 */
+		if (addr < base_start)
+			addr = base_start;
+
 		/*
 		 * Not able allocate higher order memory to back memmap
 		 * or we found a pointer to pte page. Allocate base page
--
2.39.5


