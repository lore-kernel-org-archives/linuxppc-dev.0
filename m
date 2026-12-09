Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0696E606A32F
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 10:23:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eYoY0g8p
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jksP35GGXz2xqv;
	Wed, 09 Dec 2026 21:23:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::634"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796811799;
	cv=none; b=X+5l80iEPVO40wUZSnpO/kbYWsoqWVmYvtNAWcXXDJkR8SAtARE+U1JmSFNodZQSRSMqvS1YdGIMbqJa3VIciVgzd/ZxxFCRK5YDUurTa9IRbOXRPsZQJXfpFlrOsORBR7gjbdLQQldzBWniL01SJiwgToz0GPuOx+OUpeA5w7x9n98EFqMxkS6yOQhgowysP8GWaw61L6fFK2TXx/AYXl16EeTS8mP46UviR0nIsOqOGyqK80Yry13nzoHx78yZsNRTAGIOnA8I4Md+5VcxR8eTnPBPU1qgKkIwgQ7WfPFM5AFLSvCttHyE2e7bdlSj+01E/HNfUJXi56iUqY5Xrw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796811799; c=relaxed/relaxed;
	bh=jEf71iT1XX5iFlF5WXp6x1cJF2yGkid9NcyH7TVBGQ4=;
	h=From:Date:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=iZNjb6B62N8h9iq71R+vBw6xGSiiYw7OW4bgUxFgTdIlNQ9e71sqHK8ieJF8lu1C29iUbmI4f6e8ZZG8AZCf1ynUCxUJ3o39TJpZPapJ4E8gTOdbTJ/9jJIVuGpRXdhGG5NZQPYfLMJl+vnuSf1jHxlNOIpfNbBdX5ZtvgMv1oD9V2xUofY2FUqPiGkM179HR/yYfknkbQ7Y1e1ntjuiRv+4kkiZnvIs8fuKjVTMM+bMsgsqlk6iLgsoc/E3tomX0G9yqoIZW4kL80eU5K/VfEYseYtJeQ2I/lgRKKZeDf8XbNV37uVQGU2UbVfqH2f9QWpUpdB51DTcNAR3DOgJNA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eYoY0g8p; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com; envelope-from=urezki@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eYoY0g8p;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com; envelope-from=urezki@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com [IPv6:2a00:1450:4864:20::634])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jksP24zDSz2xlk
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 21:23:18 +1100 (AEDT)
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c5198302d38so111291966b.0
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 02:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811795; x=1797416595; darn=lists.ozlabs.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jEf71iT1XX5iFlF5WXp6x1cJF2yGkid9NcyH7TVBGQ4=;
        b=eYoY0g8pLq4lt/yeO/CXfIisLcgDK/LnPKwlzONTmG7k7AFEBmkuMMMQHyVZpHHj7o
         oaBYyj2+Ix8aRPur1M2o0ZBeYSUwzjEwU+sLmgQqJcGDcj5TJZINljeRHCXOoYGDIB9y
         YN7EnlzJVKJxMofiyeqMGwMsZE2YtJjqlq8ojWVWwvKAUtXYlVTdGbMmKlGS1zqLI83B
         m03D9TaLtviZTk9nhsxR37z1ZJKV4OS6RtevBqayJCPJOTnIfoU5dponSI6x+yzN/muh
         ll2N4nHb6JFle0Eplf5EYJPsfwUJTPkoVJvh8Hy7GojQDa2QhxzxOaQRqWfhkNsfws6U
         6Qmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811795; x=1797416595;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jEf71iT1XX5iFlF5WXp6x1cJF2yGkid9NcyH7TVBGQ4=;
        b=R73us8pflGlU9PEo8rZOFkzkzz82N67JpBCo3M+CjMMa/9IruMvh37tvygNJ/L126h
         QCQJtWFYUAQtayKAVjmDcEXdbALvD8I5BM9NIoLCmrnhIADiz092b1TR21SbQfZNtVMK
         ywnlJsvdKQt+qgwdxzCNmZSTg21Ya8XloZOCsyCoJ02LC5HL5i0TZPnrVl5jhzA3cutA
         rIWN1t82RO7T3/+w+EarQj0n6Z2TQWM0WiEsG1VyPuNgAvayKZcAcJZBYEyQBo1egO/Q
         AsjF/yCCJAusRR3PK/p3+/W47DFmVL7r4oW38PAOl4hKZFyktN9ESwLSu/pmqfgB36hm
         pN4g==
X-Forwarded-Encrypted: i=1; AL+hErGmA4gS5AzazQCOhCRQGxKg+sw4nSaa/pgwCF7B15eESsMVlM6Tk72036jjb+AI13uYuWPo3dsQNXJ45KM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uESz4PfxkxhNSKmHgS3P/PW3KmpuJpxGYqOMzW7DjpZhKqj5ck6
	craJcIGKmTnnnKtDpe+ssyMu8r2+2sR20VfxlrtKcYIv53nws6Uq/yn3
X-Gm-Gg: AZFdTZex9FjAZWlXfVntDHe7YAJMqJvRmcefVNjQlRtTSBo10b2O7Ik5/FRVt/uTyKf
	8M/7sjdL4fpyT/Tn9xuMsL2rOcruBstJXbliIn50MiL1zpNjzRwC7jGyf0HG6iYfqyfFbvXdAzS
	gHC2KtxBcUiFrgjFzfMH8ekAO14ZK9gslvK1s0ugCQi3SyIUJddDgYkQs8eMyJgardxAH/W/VAP
	F5mA5pwwSWdjpiQ7h1+f/up1tZ38bFx0bHzan2JJ522GNnKHB3xJRVUNqpva0OiMCS7JFugFHpP
	sJy0LocT9JE9orzWJWd75B9kM/1u9UxWqdPEV/ibGIxM1a4vWkZvramOJ/CKEPnCfvq3HXvbAnf
	Vh62jQSRw82EbwQYpdkwjmDc8O7scbLzYgJjw/9KF2HU+tWAgWcGLp4krADGKCEILTN/pebTvab
	1jdhuohbq3Fe7VdTgrV0rCSJnCsAATVchjduVpO4qHeVLQcXKcsGappP8xxErhuyhRXz+aFlX+N
	ygqUlzQvyBg8g478V+xALBNyOCR4tOB9/z4m+BVykU2KeMF9hEsKBaO8Gct0CFiLbW4
X-Received: by 2002:a17:907:3da3:b0:c55:93b8:9deb with SMTP id a640c23a62f3a-c55964789damr181180166b.20.1796811794776;
        Wed, 09 Dec 2026 02:23:14 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c8dfbfsm64768166b.74.2026.12.09.02.23.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:23:14 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Wed, 9 Dec 2026 11:23:11 +0100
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
Subject: Re: [PATCH v6 04/10] mm/kmsan: fix the metadata cache flush ordering
Message-ID: <axksD0r1AqjKsBUx@milan>
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-5-hao.ge@linux.dev>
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
In-Reply-To: <20261203092728.157806-5-hao.ge@linux.dev>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 05:27:22PM +0800, Hao Ge wrote:
> kmsan_vunmap_range_noflush(), kmsan_iounmap_page_range() and the
> error cleanup of kmsan_ioremap_page_range() all call
> flush_cache_vmap() after the page tables were cleared.
> Documentation/core-api/cachetlb.rst is explicit about the order.
> 
>     6) void flush_cache_vmap(unsigned long start, unsigned long end)
>        void flush_cache_vunmap(unsigned long start, unsigned long end)
> 
>        The first of these two routines is invoked after vmap_range()
>        has installed the page table entries.  The second is invoked
>        before vunmap_range() deletes the page table entries.
> 
> Switch the teardown paths to flush_cache_vunmap() before clearing
> the PTEs, and before the metadata pages are freed: a dirty cache line of
> a freed page may be written back after the page has been handed out to
> somebody else. The iounmap side does the flush inside
> kmsan_iounmap_pages(). The successful install path of
> kmsan_ioremap_page_range() keeps its flush_cache_vmap(), as it runs
> after the install.
> 
> Fixes: b073d7f8aee4 ("mm: kmsan: maintain KMSAN metadata for page operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hao Ge <hao.ge@linux.dev>
> ---
>  mm/kmsan/hooks.c | 16 ++++++++++------
>  1 file changed, 10 insertions(+), 6 deletions(-)
> 
> diff --git a/mm/kmsan/hooks.c b/mm/kmsan/hooks.c
> index 69008b085658..f2d6a598ad3c 100644
> --- a/mm/kmsan/hooks.c
> +++ b/mm/kmsan/hooks.c
> @@ -139,12 +139,12 @@ static unsigned long vmalloc_origin(unsigned long addr)
>  void kmsan_vunmap_range_noflush(unsigned long start, unsigned long end,
>  				bool can_resched)
>  {
> +	flush_cache_vunmap(vmalloc_shadow(start), vmalloc_shadow(end));
> +	flush_cache_vunmap(vmalloc_origin(start), vmalloc_origin(end));
>  	__vunmap_range_noflush(vmalloc_shadow(start), vmalloc_shadow(end),
>  			       can_resched);
>  	__vunmap_range_noflush(vmalloc_origin(start), vmalloc_origin(end),
>  			       can_resched);
> -	flush_cache_vmap(vmalloc_shadow(start), vmalloc_shadow(end));
> -	flush_cache_vmap(vmalloc_origin(start), vmalloc_origin(end));
>  }
>  
>  #define KMSAN_IOREMAP_META_ORDER 1
> @@ -162,6 +162,10 @@ static void kmsan_iounmap_pages(unsigned long start, unsigned long end)
>  	nr = (end - start) / PAGE_SIZE;
>  	v_shadow = shadow_start;
>  	v_origin = origin_start;
> +
> +	flush_cache_vunmap(shadow_start, shadow_end);
> +	flush_cache_vunmap(origin_start, origin_end);
> +
>  	for (int i = 0; i < nr;
>  	     i++, v_shadow += PAGE_SIZE, v_origin += PAGE_SIZE) {
>  		shadow = kmsan_vmalloc_to_page_or_null((void *)v_shadow);
> @@ -171,6 +175,7 @@ static void kmsan_iounmap_pages(unsigned long start, unsigned long end)
>  		if (origin)
>  			__free_pages(origin, KMSAN_IOREMAP_META_ORDER);
>  	}
> +
>  	/* ioremap metadata mappings are always GFP_KERNEL, so resched is safe. */
>  	__vunmap_range_noflush(shadow_start, shadow_end, true);
>  	__vunmap_range_noflush(origin_start, origin_end, true);
> @@ -235,9 +240,10 @@ int kmsan_ioremap_page_range(unsigned long start, unsigned long end,
>  
>  		if (mapped_end > start)
>  			kmsan_iounmap_pages(start, mapped_end);
> +	} else {
> +		flush_cache_vmap(vmalloc_shadow(start), vmalloc_shadow(end));
> +		flush_cache_vmap(vmalloc_origin(start), vmalloc_origin(end));
>  	}
> -	flush_cache_vmap(vmalloc_shadow(start), vmalloc_shadow(end));
> -	flush_cache_vmap(vmalloc_origin(start), vmalloc_origin(end));
>  	kmsan_leave_runtime();
>  	return err;
>  }
> @@ -249,8 +255,6 @@ void kmsan_iounmap_page_range(unsigned long start, unsigned long end)
>  
>  	kmsan_enter_runtime();
>  	kmsan_iounmap_pages(start, end);
> -	flush_cache_vmap(vmalloc_shadow(start), vmalloc_shadow(end));
> -	flush_cache_vmap(vmalloc_origin(start), vmalloc_origin(end));
>  	kmsan_leave_runtime();
>  }
>  
> -- 
> 2.25.1
> 
It would be good to get some input from KMSAN maintenance.

--
Uladzislau Rezki

