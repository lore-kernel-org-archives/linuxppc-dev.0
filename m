Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0366E606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 02:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G5kUUa8Q
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlHGr5VDlz30Qv;
	Thu, 10 Dec 2026 13:49:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1333"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796870964;
	cv=none; b=FbNY0nP+bpvMFtfMOZFo5Abe8lRUCZkNVaLGtg8C0TeC2zUm+tvrXUYTJgrnr+h3ze5H58UaNaIkZs4dzcZUdNCBf54+FQ37X2Dnkrb0Mf0HXbsunoeUP8Ocd1E9cbY6NXMl5RkTOxXdUtiuqU9qPusAUMPawk8uY9jadTCZeE513Wdjk1WLD8mLMfFB6MNMMJAwhqUtFiLLIP6BlPo86Xi1VikTHDSXlLZV7pS4iQVkPxPk3fsJo8iMUmoGgo5Rnq240xfEF9NJxk00pxih5NeeVocNBPRfuRqPF4fAKt+nG8e2GZM1kEZPOIYfgNt/rrPnC9iAKT/5kHkkIWsxLA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796870964; c=relaxed/relaxed;
	bh=8loU8TxR4UpRGyuX4BZVpqWzmtNYe3Pxivp6vEt4m5M=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=TmGQhMPMgdNhnLe88h4LgmaeiL/GZIdv0Eut9pRiEDgNdgX8eYh4//ixf3CvA4QnWjbk1EJ6PIMqlIZZdMxu3SMis9BrHdL4E3MPiIgDm8BYpgO4of3pBESzL0LEh6hPlGq6YFi3fpEYezuRxWkaiyntRPFlrGWCIx6Zbv4eVAD7ExBH3k0YtI9WfLMhmbzkMiR6DDt0J24rufkvaHalKVtA3h/KW5Sy5WeQDY59FzZKB4REeeH8E/VTeJQhr0O3YzpFKTCUGldT2YHxzGkfNXl9fL4DYS2LDrV8KTv5DFmKyUQSPKPXggjk1dDPbV8KcMUYe6qdGcJHpLcTIDwpqQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G5kUUa8Q; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1333; helo=mail-dy1-x1333.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G5kUUa8Q;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1333; helo=mail-dy1-x1333.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1333.google.com (mail-dy1-x1333.google.com [IPv6:2607:f8b0:4864:20::1333])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlHGq5mDQz30Lw
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 13:49:22 +1100 (AEDT)
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-3874cf36e63so264077eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 18:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796870961; x=1797475761; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8loU8TxR4UpRGyuX4BZVpqWzmtNYe3Pxivp6vEt4m5M=;
        b=G5kUUa8Qb9DmhDfjVRjfBfJI4ajTptssdrNvNGMF1nUWM0ljqfGRR40xO3ufUhwbIu
         BBhxaxK3SiQmx11CUocex9zlGhtcR8/xLm5oQXRHikn4L+qt3NY/M/+a1Mlcfw74w9vi
         AmfC0T8HikUSjTHfyUub8Zo7i+d6eEDaY2fyMemv3oeTdzOr8J3WPxwGe+HMW8nXXacs
         CZHG3L8+pyGQX/szD45mahKpbpkbj24IATsxdjbsnpkEDoxdhN267IWcr1eYy2+ZaEz5
         9lIbWSBmnAHWKkwQUqTZsbLKDsPuki+T4FSWoUpX6ndV7dhnhoBNjyV5Udyf2ynfDxka
         cd9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796870961; x=1797475761;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8loU8TxR4UpRGyuX4BZVpqWzmtNYe3Pxivp6vEt4m5M=;
        b=sxmbjdI6AhBW2xbRqzsMopcBP2nrgUbqvFngVwLGmEw+JkpbZmUR7p5yNuOQMppCMb
         83XWfqWoc+FTRgpg7o9CPyOfmtWOU/qp5B14rRpsuyvUgHslcxW1z4PhNOfkXdgZJBh2
         9HKPu925bpBinaLme6JYJvL2vKqaouvu9OnXR9BkTO7+6ERd2dfeKaSxxJkxFSnSVFEA
         yAwxWFI90vOLEoe3ydqkOorR5ZEIW7Q0E3hqPlPXFFmRjaEXuhPo1DeagGpdoaRCInUa
         N/G6wcbmRMGJPquyiDg8CprB62FuUXyBB5Yo+qOTtUnTb1QbqHbukPZNppdgGjaGE+uL
         suGg==
X-Forwarded-Encrypted: i=1; AL+hErGSD7JYLf4Oc/orlsFOiSF48B1mC1drpfKHCZYz12eofJ/1KytSp+kO4NTV4g5ka02H7Uko7/WwTNCk+dw=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGyOzzPr5PEle6cjbHKW6X3LDCtUSCKko1P2ELjV2cIFxP/WrUp
	uLkySndPrfOeM1zh9k9fMo83+IAv9qmVcyPNUPHobjYSiSmVw57TEC7/dypskA==
X-Gm-Gg: AZFdTZeJgeVk5fJgeJAyP77CnwiZ6O5yCtCSyyEPvzGArZBTldXvF4lH9FSKXaz4QwA
	F5cCZLOpTirtT5eM5Uim2YwmrOhInXuzYHoFulhHqGH1I+Z4luVOyx+f3yHoaGlADOBGNjjVrcI
	Fs779MNIBBaEjkFulAUVMCDamo/Mz4n4/219pM5S2o0atsGjYQziljF61VlYeEmRgfnjiToLYJl
	uHV7rb9CwT7ScSsEnm6p6XJAee43cyMWQaDMK+6DTHEPzWeyHN9UHCUq4HRYu5zgh6IIB8LSXwy
	+k7N4QVIdAFIiVUmA2SY+/h5VFE6NXlJAMoLOm0KAfqgxuZVsc5x7yNd4A8OM5CG+FIixYJvLGY
	03ns9/iR4kLVviinqZU8uqe1SwWhtFQBnYFhv/b8dcJY0xl9AOoN31N4qpOtRVDlQqTit2lwhX/
	UzV/ViWM0+nnYE+weLHGfyAgjWQBdNAe8/6wcBA8Svhx2LFngHMMZDeQ1C6BhXz79osiiL2EAMM
	a172oqcvVGAazSQUZ9F73BkdfmGjtloRO5iEMR9MqNtG7H/BsAgm86fGooN7Y+MZSb1lVxC4K2H
	P4Zjz/XoEA/R9agW2BpfWzS4M2Y=
X-Received: by 2002:a05:7300:e92f:b0:387:428e:611e with SMTP id 5a478bee46e88-389bc3af3f1mr4267812eec.23.1796870960454;
        Wed, 09 Dec 2026 18:49:20 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef24cbcsm14592009eec.5.2026.12.09.18.49.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:49:19 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Zi Yan <ziy@nvidia.com>, David Hildenbrand <david@kernel.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, Zi Yan <ziy@nvidia.com>, stable@vger.kernel.org, Madhavan Srinivasan <maddy@linux.ibm.com>, Andrew Donnellan <andrew+kernel@donnellan.id.au>, Rohan McLure <rmclure@linux.ibm.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH v3 02/10] powerpc/book3s64/mm: don't count invalidated PMDs in page table check
In-Reply-To: <20261207-anon_vma_uaf_fix-v3-2-1f2bc85c5583@nvidia.com>
Date: Thu, 10 Dec 2026 08:08:42 +0530
Message-ID: <8q1xvozx.ritesh.list@gmail.com>
References: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com> <20261207-anon_vma_uaf_fix-v3-2-1f2bc85c5583@nvidia.com>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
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

Zi Yan <ziy@nvidia.com> writes:

> pmdp_invalidate() replaces a huge PMD with an invalidated one
> (_PAGE_PRESENT cleared and _PAGE_INVALID set) and calls
> page_table_check_pmd_clear() on the old entry. This decreases the page
> table check map count. When the invalidated entry is later replaced with
> set_pmd_at(), page_table_check_pmds_set() in set_pmd_at() decreases the map
> count again because pmd_user_accessible_page() still counts it as a live
> user mapping. The same happens when it is cleared with
> pmdp_huge_get_and_clear(). Then the map count underflows and hits BUG_ON()
> in page_table_check_clear().
>
> Found by code inspection and confirmed in QEMU (pseries, POWER9, 64K
> pages, CONFIG_PAGE_TABLE_CHECK_ENFORCED=y): MADV_COLD (before v7.4) or
> mprotect() on an anonymous THP hits the BUG_ON() with both the radix and
> the hash MMU.
>
> Fix it by only counting entries that are hardware valid, so an
> invalidated entry is skipped, as commit bdda2887cbf39 ("riscv: mm: exclude
> invalid THP PMDs from page table check") did for riscv.
>
> While at it, update the comment in pmdp_huge_get_and_clear(): remove the
> migrate_vma_collect_huge_pmd() item, since set_pmd_migration_entry() no
> longer clears device private PMDs, and add move_huge_pmd(), which clears
> a non-present PMD when mremap() moves it.
>
> Fixes: 641d47d4c963 ("powerpc/mm: support page table check")
> Cc: stable@vger.kernel.org
> To: Madhavan Srinivasan <maddy@linux.ibm.com>
> To: Andrew Donnellan <andrew+kernel@donnellan.id.au>
> To: Rohan McLure <rmclure@linux.ibm.com>
> To: Pasha Tatashin <pasha.tatashin@soleen.com>
> To: Andrew Morton <akpm@linux-foundation.org>
> Cc: Michael Ellerman <mpe@ellerman.id.au>
> Cc: Nicholas Piggin <npiggin@gmail.com>
> Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
> Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
> Cc: Shrikanth Hegde <sshegde@linux.ibm.com>
> Cc: linuxppc-dev@lists.ozlabs.org
> Cc: linux-kernel@vger.kernel.org
> Acked-by: Usama Arif <usama.arif@linux.dev>
> Signed-off-by: Zi Yan <ziy@nvidia.com>
> ---
>  arch/powerpc/include/asm/book3s/64/pgtable.h | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)

Thanks Zi, I too had the same fix in my local branch for fixing this.

The changes looks good to me. Please feel free to add:

Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>


