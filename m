Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD3F606A31D
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 05:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bVQHsuBk
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnCHf6WJhz2yks;
	Sun, 13 Dec 2026 16:56:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797141406;
	cv=none; b=k3CFQAmDkzPWh82VEg8GwV9bY8zBcL3qTwA7TVW20b13uWkc8yrlmeLodgsUSdIUbLq9+C1pdGnAhJkxMEDZyl6rQ7dgS3QxF2kB/feY7J3O/cfHKAsJiadt/WWoG9trkmFna7V1n45JMPYvTTytMkrDNeXl+Ne40G2tLy+R+kSmn6+1vOBDGPBbk8NxsXCzmza9rUa4IjVlzreoRzP93r8sT48p1C9kMRcWt2kq2oGCXZ7Ex3+NwbyFOOpNfY3qapkxt9ZQhwPyEx4Xxz6UnjU60zdVxfZafPbHOdTJOZjCE4CCHhJphsmos2TTF9TNspmP/YcyxaBmYxpmroC7XA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797141406; c=relaxed/relaxed;
	bh=35S1kyXw5YfNoRH2wyjdiLPT8nOVblHUDBJk7ihqB5I=;
	h=Date:To:Cc:From:Message-Id:Subject; b=W591mPtXaZOTnnSP82TQlrcwAqpNAuV9tBV1v+egIHHNf6XmYFsW0sq3+zyrG8hQTAzc1o459uq51ZNJa+SMAt7nsT4Y/gKQ2U2nZ2kuI/xvz08+fv5O+wjWH8BZ50FX+EyX+elq0EPAmp36SXwJN0KhRLjJBMC8+jkRzRkPS5tv9BxfPaC3ImFpWu7thwF45hszmkaI3IELXCDTqbspt0DshTKC7w0JHIflzIeoehys6giwAP+gpPkFOw/HjInDQ4LAqYEyAA/d4txPIKshcdsBLBDibhOS5mn3+RXrP1qL133SfVnN1TCGdcmgAzFmSiC2Mrj0UPIG2D7DNJtzjA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org; dkim=pass (1024-bit key; unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bVQHsuBk; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=akpm@linux-foundation.org; receiver=lists.ozlabs.org) smtp.mailfrom=linux-foundation.org
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bVQHsuBk;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux-foundation.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=akpm@linux-foundation.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnCHd60YHz2ykn
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 16:56:45 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2F655601EC;
	Sun, 13 Dec 2026 05:56:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C698D1F00936;
	Sun, 13 Dec 2026 05:56:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797141401;
	bh=35S1kyXw5YfNoRH2wyjdiLPT8nOVblHUDBJk7ihqB5I=;
	h=Date:To:Cc:From:Subject;
	b=bVQHsuBkG8vO6YQsGbqmrrYQN2Lpcct7fVcrdgokyUnrXVwa8OEKaIdYfh4xe17IE
	 4b1xXmODZ3xgMz1eWH4K33cd+gBVnlqb1m+8vo4eMa9c/Gx79Lg4RAqefFjLCu1JTV
	 cBco1OUM95PqU4+2IPHMJI6lNr1NFjQs36yOv8GI=
Date: Sat, 12 Dec 2026 21:56:41 -0800
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org, Andrew Morton <akpm@linux-foundation.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Donet Tom <donettom@linux.ibm.com>, Nicholas Piggin <npiggin@gmail.com>,
 Muchun Song <muchun.song@linux.dev>,
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, stable@vger.kernel.org
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <cb2f9b2d852843179a1abcf644a6caa2.1@linux-foundation.org>
Subject: [PATCH] powerpc/mm/radix: map only the requested vmemmap range with base pages
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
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

The rounding came with f5164797284d, before "mm: Generalize HVO vmemmap
population", which makes the left-over entries fatal.

Fixes: f5164797284d ("book3s64/radix : Optimize vmemmap start alignment")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Cc: Donet Tom <donettom@linux.ibm.com>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Aneesh Kumar K.V <aneesh.kumar@linux.ibm.com>
Cc: <stable@vger.kernel.org>

 arch/powerpc/mm/book3s64/radix_pgtable.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/arch/powerpc/mm/book3s64/radix_pgtable.c~powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages
+++ a/arch/powerpc/mm/book3s64/radix_pgtable.c
@@ -1069,6 +1069,7 @@ int __meminit radix__vmemmap_populate(un
 	pmd_t *pmd;
 	pte_t *pte;
 	unsigned long pfn = page_to_pfn((struct page *)start);
+	unsigned long base_start = ALIGN_DOWN(start, PAGE_SIZE);
 
 	if (vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
 		return vmemmap_populate_hugepages(start, end, node, NULL);
@@ -1149,6 +1150,14 @@ int __meminit radix__vmemmap_populate(un
 		}
 base_mapping:
 		/*
+		 * Base pages below the requested range would map the
+		 * vmemmap of other sections and would never be freed.
+		 */
+		if (addr < base_start) {
+			next = base_start;
+			continue;
+		}
+		/*
 		 * Not able allocate higher order memory to back memmap
 		 * or we found a pointer to pte page. Allocate base page
 		 * size vmemmap
_

