Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA10E606A32D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 10:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pE+avWeI
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jksKQ3lyVz2xlq;
	Wed, 09 Dec 2026 21:20:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::62c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796811610;
	cv=none; b=UIJFOo8K2D7Iq2ml3Mn57+YAUV1bqYzSoine7mAER7jIfUoP0GT2qKhjmFlnqDHKnKYa9CiP1kuV9T6z9+Sw1eJDu9HY3HJK4Y2es38GIcx3DcZR+H4gVMzyz3D1aB6Zx/WnG5EjWb20KN7ymnVGCu9s5lIKW3ppLPRRwk3m6Hi3857yBiQi44gbmEUf2dabUrfwOGl6Fpf7P0rfvKMgISXipxwvHZZbQjUmyVlsyTboVJLL2FbDlXOFKXfe3VrPNN5bPNlaLPRGMqFW8AfdAQFr0LWAgnDJ09dLDmQXvlLONinqEZgrFftbA9QEKEDc+qTO1pO1ThIS/C3E6rpYjA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796811610; c=relaxed/relaxed;
	bh=KqBrV1C8+2yjDS5YBAIsPKrDFsi7F1ivNKcLo0TEBDg=;
	h=From:Date:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=Woqw+AW1TAZbyVrmmcVAeoNHdGEBXncTYFoDENzCITs2Gh0IbPDDGsARNmRX2ctEAKefZki1n7YbrNjJDqM02f7aOYqR391F0pD4lhMGKpO71LWs1weQ0Qopm7UEUQlAW55EgyvfdDeOpyi8p57Tl+ZIwAUeospatH7JXcMb+DQ5IlKVUzaEEiGkLQm5Ousti9FwOPjiijWMb8SyYQVsCQI37/Vr2eFW5g/1E/ngb6N1n97wqr9iWiQTU1Uw2lVHTE3d/WxHq8FOZIqZEHk/htoNg10k9EoSZFrGhV6dN7rP6cER4MANVuF296jXTMt6gHUauH6pYzDQJDJiycI6nQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pE+avWeI; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::62c; helo=mail-ej1-x62c.google.com; envelope-from=urezki@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pE+avWeI;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::62c; helo=mail-ej1-x62c.google.com; envelope-from=urezki@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x62c.google.com (mail-ej1-x62c.google.com [IPv6:2a00:1450:4864:20::62c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jksKN5Ytrz2xlk
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 21:20:07 +1100 (AEDT)
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c52640e8b95so131604066b.1
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 02:20:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811604; x=1797416404; darn=lists.ozlabs.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KqBrV1C8+2yjDS5YBAIsPKrDFsi7F1ivNKcLo0TEBDg=;
        b=pE+avWeI/n69V5wI9r1QUe+xzBmFRMVZxP98zzdZ5vanayp9m0sVseI6gy4D0bgCwy
         OzS+N084TGAt4bWGAcPyx5TA75XJjrFNrI9USGZeRMewbPeB7x8cFdUQFUwraZ9rXiPz
         GpNsQHH5Kb1dbTcKB/9iHmwMRGIgfc3XggLINyTZ41CyV1+dLLc6cWUjNSIQX4RroIjx
         vOZaft+nUxhIMzdbqBOp5TidbNystJyqvVuvDhvWOTLuEHCFi2qZ5+A1FZX+D3HqRQ2S
         ioSyBIirSC6yQLy3eCDeFC0t+ECKPogJZUB+zLHj9R3VtrlK6HLoO5YmbDsMl9/1GtVn
         2R+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811604; x=1797416404;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KqBrV1C8+2yjDS5YBAIsPKrDFsi7F1ivNKcLo0TEBDg=;
        b=g9L/xniFprHakYkEDZlRyw9aBLk4b+XH9rjOqZ3j7I1QVd+D9eMe5I3B77AIe9AZLg
         W+CoYasEF2ZVzlCmGqyTzUHFGqdEL5HKVvquSRcxyaSFmBzrXtFOBl5bwzB0fNnaMeAQ
         adfXIfk2rtzXLj0MqLIEf1YOYqQ8sfFgtaPCqVReo7l4aZsfqJVafe1Mn5jIEC15egKM
         eq/wJjN66M93KnKjBk1Qi50PSo344FUk2TsD5f7d5bVINQMJf4OygHCm7YYRwGY4vGb0
         Xj0U1vvOtlffIeGaUwmLftxrvawJmf8jOP1vPwhF7nKn/A+Jqsv35iBsCAAl7XiVPeLU
         JkjA==
X-Forwarded-Encrypted: i=1; AL+hErFYUns/UIk8uY9roIFwGGUPTpBVKzsJv0MTpHmx0qBmRtht88Pm6/Ik5Kztmr/XYb7gscE555JyOOUplfE=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHZE3TyNJtVfEMBYyv+JzeoAMeU+A4WbTBgnR4NPZsFJ+VNiDb4
	eOO8R8bgw8YCGsYJARzOKlcByLTm+XjZC3HqkjKeD/f1SVMI3F0JgIfw
X-Gm-Gg: AZFdTZfDID3x5Enp/YAmv1l24EpYY8MnnAeVKxbkAkrJLnGy0dzED1Y3djMozjAcbth
	imPs5FYdM5jJiI/p8m/jc8SjwKTNy+30YZxqMZKu/rTE1yzJ+jFmKydIE23qSdh2PUVZiA+RBiz
	OZjjdedI/NxBwurjXSUJsC2wipI5bAU5lWKNMbIzjpDzaNtWWBmsv4qYUHC1pc+8IC6IG2FQ8IE
	oHEZFHMXmDE4XvH4i4JemIwCuJIV0w9FdmFLOGtCL9JTZy99DLmBXsDmAk9tfYeO+0H4sdk0AZA
	6Gu2ie4yPGxXP1YGeDV82ed6pvqfJkvVHBCvYnoJz6zdngTYQxH66NncCcwJ6QuvvblUqVi4pT6
	ILHVixBWZ6OSltxesuHPBhxEJgkVxOfjSP1beAQjXSjcpdz7DXF1drfBaGBRpED8May6gTjRAnf
	JYxsPHP4HT7vrEEDjljyeWQx4Xg3AjH6FZGFFuFsiKNmBm8EZc94wpXg4Ts0Ctp2+BhLz1Lp4af
	BOmNKii4IQy9yybegoCRPtFUrcwGOGBgd4bABOQ7JG3Bdeoqk2JpUPh7u8xOeP14s7hji/IkBUB
	NEeRBs7yXP3RYA==
X-Received: by 2002:a17:906:5184:10b0:c50:f0fe:438a with SMTP id a640c23a62f3a-c55960f5b99mr164005066b.8.1796811603541;
        Wed, 09 Dec 2026 02:20:03 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559c30b688sm44204866b.78.2026.12.09.02.20.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:20:03 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Wed, 9 Dec 2026 11:20:00 +0100
To: Hao Ge <hao.ge@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>,
	Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>,
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>,
	Christoph Lameter <cl@gentwo.org>, linuxppc-dev@lists.ozlabs.org,
	kasan-dev@googlegroups.com, linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v6 03/10] mm/vmalloc: fix a typo in the
 __vunmap_range_noflush() comment
Message-ID: <axkrUIjwIelxPTPa@milan>
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-4-hao.ge@linux.dev>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203092728.157806-4-hao.ge@linux.dev>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 05:27:21PM +0800, Hao Ge wrote:
> The comment asks the caller to call flush_cache_vmap() before calling
> this function. flush_cache_vunmap() is meant here, the old comment that
> commit 4ad0ae8c64ac ("mm/vmalloc: remove unmap_kernel_range") replaced
> said flush_cache_vunmap(), and Documentation/core-api/cachetlb.rst and
> vunmap_range() both use flush_cache_vunmap() before the page tables are
> torn down.
> 
> Fixes: 4ad0ae8c64ac ("mm/vmalloc: remove unmap_kernel_range")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hao Ge <hao.ge@linux.dev>
> ---
>  mm/vmalloc.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index 1fe81a7e617b..1580b2c72727 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -506,7 +506,7 @@ static void vunmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
>   * vunmap_range_noflush is similar to vunmap_range, but does not
>   * flush caches or TLBs.
>   *
> - * The caller is responsible for calling flush_cache_vmap() before calling
> + * The caller is responsible for calling flush_cache_vunmap() before calling
>   * this function, and flush_tlb_kernel_range after it has returned
>   * successfully (and before the addresses are expected to cause a page fault
>   * or be re-mapped for something else, if TLB flushes are being delayed or
> -- 
> 2.25.1
> 
LGTM:

Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>

But Fixes tag looks odd.

--
Uladzislau Rezki

