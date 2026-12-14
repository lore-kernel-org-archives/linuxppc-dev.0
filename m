Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43279606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 06:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tRr4M6wp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpS0V2h5Tz30TY;
	Tue, 15 Dec 2026 17:32:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::429"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797316378;
	cv=none; b=A2Dy2p/wc22waiGvAeBKoK0POWh0PT14tn1ob/wRs4OGgpbsWiIUp6DhXtP3v7H2tLOENPD4ulwYJrm5TrRCftBsxXJetJ7BWoE7JRCOBlQr06fyopcfiWBu5QKrPVceOeUESXUJ8t64JpwM0oz/RuAycLu9gydKcsXbD3NUpF++Rl8b+C/XUG5VcyeMHw99XDA8D5e1ehZSwBIc4FZC1nAW1uMkuHWT7WW89gzGEB6LEuG49OgpwLW8KieI6KuJN3NckmF6YMDoweiHbKaTUVBNga1ZhF1WFjCRXwES/gz9W+7Wwq0JhQ2WHDUpfSevaz2yY/0HG747aRGW8XTk+g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797316378; c=relaxed/relaxed;
	bh=foYJGsFlFtLRw7JWOqBQsDvF9DiAJhJO/GevubUwqa4=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=c7v4mfceWGZH6PLqmWHWER/KKF3IX+z1P6NG64k6kECsuLdR5tyAdziIAuqVGHYmHmP5R9uLQZqUithTnD0Ior2kl0niZhTaWaBBzfbLDPsnpRS3Jjv9dCMW2dgjO3MkdzpyPmCNCrIvrUc4Lsc/TTzLBA4G8E/baHbMG6U4ksBbpI5uCTBUM7OnOUs4lgln02ocp4ymE4MJk0gNmh3Ws5fiCP6rcn2+qzIizXe6V94fonN1SYuGG1HrtVXd9PDUThqi1anWR4hMRaSTCSYRUOUX5dFyqlPCyumaHyo95iXqvS4c4URVzWYUWR4nTwX3t3bEIo/Z9dWM8GRTLiIwhg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tRr4M6wp; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::429; helo=mail-pf1-x429.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tRr4M6wp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::429; helo=mail-pf1-x429.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x429.google.com (mail-pf1-x429.google.com [IPv6:2607:f8b0:4864:20::429])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpS0T2vrYz30T2
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 17:32:56 +1100 (AEDT)
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso225278b3a.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 22:32:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797316375; x=1797921175; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=foYJGsFlFtLRw7JWOqBQsDvF9DiAJhJO/GevubUwqa4=;
        b=tRr4M6wpoo3f72rPx6hQ/AjqrutI0RMwL6VDsc8A7VGOr3DonBmv3ir5iu20h6SjZs
         qnrvPYV1E/Yj0l3CzZGxyoOWMq+QSX2ipMC2xgnZEqhBNFFeOGMSUiyFB4IaVUNwTYIc
         vuZ2R+l5NzNiFTmg/+A0Iht9d0VWjjT8ySym7BK6h3sql/cXidlDJTWiDdck3gzVFX2L
         GXvdXHPBLtkzPBehqS7mhoRAkg582J4UcEPINLjlS0JedhGj9dcSIwRpxQ5EszIw86sK
         5s6z3A8eYAAjNBtqLQHZ+PJR4f9ypqP/xYqQ0uvXvRO1cwYCVE9UZwhFdbcxRlrqOyFU
         nRxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797316375; x=1797921175;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=foYJGsFlFtLRw7JWOqBQsDvF9DiAJhJO/GevubUwqa4=;
        b=Zx0rg1RNXkcZT3HTmZxdH/wsn7g564gOSZJa/UJr3ZJm46eYYNkv4Ev3dZ7HX0BG8j
         r6TWGab52VyZMG12NyQSJeHQUE1Br2CmyZVipDwY+qjoAFkHQkLDu5jGg4FAWxED247r
         2sz40vWh4YDoyKglAdKw2F4koylqhj+cxIcOykfaJEdz8PTaLoRohNt6HoP3+BMI2PUn
         cLFMPQtWzc6jlRTxNvRly8/2TQrKpnVC9xZ/UoKDy85fJYN3gqQGT4YLTQ3BKrH9vBP2
         uNI+igE17DEiWI3m2Z+aC2CbzUjwrO2x50dDa+9/XyLRSATBQReE9cWkJoWPzIwmbb+5
         A85g==
X-Gm-Message-State: AB4q+uF5XJ0OVHY8dWiH9A+eJNyDbdxal/jhQdwuc7vr5Iqwxnz+fs1x
	8/SKh4NZaeOkQY5iyXR0O7hiiYqHnZBCnoPoOMOHg5XY+KR0ZwsNMjJz
X-Gm-Gg: AZFdTZfgiXrrJSrn2J/bzdWi6mYC2SOu5XzRdiwCB8P/2DgUdi4pJA+nhK6i1uM60cs
	KczNd2ajtUFSMUgnOt3bTzbEPcpYAO5ukyu8PG3T0SWJhoxeBmjVFlscB80uNxWNGzVCZkdJp32
	LedXLhn7Ka8mbaNjos3fLbjl2AP5Fm3hGQuXhlBqGIezRJAuCtHiqLdd+V5vktPwI+6WIXMQYtZ
	HOLqu9KG21k27vLAKAsf2uN8Pr2IcpWAVoqq9pFoNgFDT1ghwIUkZ+QZ2VzyXy95vjhYD1kGc1Q
	zm+pJdYFq0YouFrjc3LU7UY9NS/SgSBSpnHCFcZsFT3AlFF5Gjj1yjv4Ztr7e5OnBe6LUXyxRus
	qhG0dNmElMxUrs+7wQyBME9GTEYSrNX1LvE5hhnVd/Q1JNqjy6zN1phOrvLd9qKYI4m0jO4bevn
	b4BSQPce9MCPauBWE4ueHP44YDAZe1dSIHFs0o+ErE9KLLhjwwkWA34za5VOOihnHfmpdx7voj8
	um9eVhkS7Rpalooc+9xhVrl6dYvKqLclrp3Rhhen7FROLZIt0/NHft8E9KBWwXF+gmlXdl4NRfj
	myHjM/IQ2LUGTcZKN+yfVDtr5+F6YVL1Br9c1WzMNJoeszh5
X-Received: by 2002:a05:6a00:140a:b0:8df:49d8:9c9 with SMTP id d2e1a72fcca58-8ef3d340889mr836195b3a.31.1797316374550;
        Mon, 14 Dec 2026 22:32:54 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b5ac1sm832703b3a.42.2026.12.14.22.32.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:32:53 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org, Andrew Morton <akpm@linux-foundation.org>, Donet Tom <donettom@linux.ibm.com>, Nicholas Piggin <npiggin@gmail.com>, Muchun Song <muchun.song@linux.dev>, "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, stable@vger.kernel.org
Subject: Re: [PATCH] powerpc/mm/radix: map only the requested vmemmap range with base pages
In-Reply-To: <cb2f9b2d852843179a1abcf644a6caa2.1@linux-foundation.org>
Date: Mon, 14 Dec 2026 10:09:32 +0530
Message-ID: <mrq8tr0b.ritesh.list@gmail.com>
References: <cb2f9b2d852843179a1abcf644a6caa2.1@linux-foundation.org>
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DATE_IN_PAST_24_48,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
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

Andrew Morton <akpm@linux-foundation.org> writes:

> On powerpc64le (radix, 64K pages), a 1G-aligned device DAX namespace
> failed to probe after a neighbouring fsdax namespace had its PMD_SIZE
> vmemmap allocation fail, and kept failing after the fsdax namespace was
> destroyed:
>
>   WARNING: mm/sparse-vmemmap.c:268 at vmemmap_populate_basepages+0x42c/0x680, CPU#7: ndctl/470
>
> If the PMD_SIZE allocation for a vmemmap block fails,
> radix__vmemmap_populate() falls back to base pages, starting from the
> PMD-aligned address rather than start.  That maps vmemmap pages outside
> the requested range.  A later hotplug overlapping that PMD finds PTEs
> already present and hits the WARN.  The device DAX namespace then fails to
> probe.  Skip addresses below start in the base page loop.
>
> The rounding came with f5164797284d, before "mm: Generalize HVO vmemmap
> population", which makes the left-over entries fatal.
>
> Fixes: f5164797284d ("book3s64/radix : Optimize vmemmap start alignment")
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> Cc: Donet Tom <donettom@linux.ibm.com>
> Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
> Cc: Michael Ellerman <mpe@ellerman.id.au>
> Cc: Nicholas Piggin <npiggin@gmail.com>
> Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Aneesh Kumar K.V <aneesh.kumar@linux.ibm.com>
> Cc: <stable@vger.kernel.org>
>
>  arch/powerpc/mm/book3s64/radix_pgtable.c |    9 +++++++++
>  1 file changed, 9 insertions(+)
>
> --- a/arch/powerpc/mm/book3s64/radix_pgtable.c~powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages
> +++ a/arch/powerpc/mm/book3s64/radix_pgtable.c
> @@ -1069,6 +1069,7 @@ int __meminit radix__vmemmap_populate(un
>  	pmd_t *pmd;
>  	pte_t *pte;
>  	unsigned long pfn = page_to_pfn((struct page *)start);
> +	unsigned long base_start = ALIGN_DOWN(start, PAGE_SIZE);
>  
>  	if (vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
>  		return vmemmap_populate_hugepages(start, end, node, NULL);
> @@ -1149,6 +1150,14 @@ int __meminit radix__vmemmap_populate(un
>  		}
>  base_mapping:
>  		/*
> +		 * Base pages below the requested range would map the
> +		 * vmemmap of other sections and would never be freed.
> +		 */
> +		if (addr < base_start) {
> +			next = base_start;
> +			continue;
> +		}

Agreed with Sashiko review comment that, if we continue from here then
this can cause a bug on older kernels like v7.3. If next time the allocation
succeeds in vmemmap_alloc_block_buf(PMD_SIZE,...), then
vmemmap_set_pmd() can hit a
bug due to:
  	VM_BUG_ON(!IS_ALIGNED(addr, PMD_SIZE));

Instead, I think we should do the following:

 base_mapping:
+               /*
+                * Base pages below the requested range would map the
+                * vmemmap of other sections and would never be freed,
+                * so start at the requested range.
+                */
+               if (addr < base_start)
+                       addr = base_start;
+

Sorry, I missed it earlier since I was focussing on non alloc failure
path and also on upstream vmemmap_set_pmd() is removed. However Sashiko
noticed that this could hit a bug on the older kernels, where we still
have that aligned check.

> +		/*
>  		 * Not able allocate higher order memory to back memmap
>  		 * or we found a pointer to pte page. Allocate base page
>  		 * size vmemmap
> _

-ritesh

