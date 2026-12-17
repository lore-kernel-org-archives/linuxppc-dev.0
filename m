Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3A4606A33D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 10:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXGyvqXz
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqnlj1M7Gz3bcP;
	Thu, 17 Dec 2026 21:56:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::f36"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797504993;
	cv=none; b=hdF7uT+bH2InhY3F8fSghhjJsky9JRCPbr+IRyMtZM/zrA0Fvwzd512NAR82iEa9bKlbb5Q3W+XPKVVDmqRc6BP6hIjLkaWZ3kz+rHSpjlM+Fhd8Anc0cnfiL6stzVFv2x4NNaqDaqVvfjcR0fa1EnbfPAnyyIcZycZsIf2sRQmkPhfW4wAk+/DYdAGiy1STjgKDLFBW8/g1l/fGiamtfZrOMn6dxZR43xRejIRO4M9ZE517Vh8EQjHOjZoJKZL5IzO6VrrwOW8Jka5D6GamdRuYpkOTJb7bA/h5DlTswVUGj56iaVjYTB6KVVLLjqq8V8dMWZxgDKazKMCHm3GJjw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797504993; c=relaxed/relaxed;
	bh=9JOr944NQVHA1jQIS3V9AeLGU4XUdEd1o2132CQUge8=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=P4PZPBVpvClGjrIUXDaZeuM93zR/EipHFNBTLqKjsOal/UgC1vuEe5GVVjuhvpUwCX+mdXjQ4JMu5Y4skD9Ri6bTNzh0eOWuSKyhbnb837G43J7ki/av5LJGdq9hXhLkiczzqzJ3ErRxZKDu8huRoACwVm2v/svn9fKtUTjOrT7i3xFM0JyIni/DTkKQ2fkqv0GZCIhJJ1L2Q/7wMomTCT+UYF+cjAGe7ffVsQh5RnuFTZxa03l0zT9WdnII6bHxsTVkxOI6PN4XtWQzQ1GuliRep1Uo4xLqgBAZHwlstmi8EUuAK0pUxItx2EIYos9aguNFqj0LxO1003ul5VzchA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXGyvqXz; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::f36; helo=mail-qv1-xf36.google.com; envelope-from=joshua.hahnjy@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXGyvqXz;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::f36; helo=mail-qv1-xf36.google.com; envelope-from=joshua.hahnjy@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-qv1-xf36.google.com (mail-qv1-xf36.google.com [IPv6:2607:f8b0:4864:20::f36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqnlg5cCSz3bZs
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 21:56:31 +1100 (AEDT)
Received: by mail-qv1-xf36.google.com with SMTP id 6a1803df08f44-92134c4592dso5523656d6.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 02:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797504989; x=1798109789; darn=lists.ozlabs.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9JOr944NQVHA1jQIS3V9AeLGU4XUdEd1o2132CQUge8=;
        b=kXGyvqXz9sGjkCKCqs4ZEeNbNFj9k8+xFjrefqE7s1krxgPrlvryLiotte7g+PL5Tl
         OiF1LdMydyYLA2UQmKY+wAAP4iR41MY1VF/zp2wOy8LJGb0oQnEkdJJCvnK3aW0EXHN6
         a/QW+q+wc1UJge/D3d66nGO6hIkYTTLBoRSXWAIAOePIsi52FSPutegHKi8/oyVtOOl8
         pmHI+5reCyddtgcpOM/qNtQ7CThDaxaQ5p7viwHjV8bqry41hH8Uznfg8K3rQnygKMAG
         O1eX0UiN2dsevrKHaC+Zk4cGWWwTAecqIMh6F9dX95DLKF7MKcEhny6htj7brQ4Xn9gD
         qyNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504989; x=1798109789;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9JOr944NQVHA1jQIS3V9AeLGU4XUdEd1o2132CQUge8=;
        b=KadE0UEbAmrn0PtYUpXK0e9O1xL6fox3UcaoReifOIBpQ0mKlGjxx1qSzGeqFyaCcC
         YCARRgEcaeIgQHjTznK5R8S0wDjN20o+27FTJtdVyBONa/E9rQiLa/bcc0nwRrb1bvMd
         XVxPabp3+TWyj/jO2SXwdbxZhBuWMJVTmOOynQ8tToD09n7Jhz4IbAqY8VIJkndBCLUg
         KeEbzHQFWJIgySX3NVU5pOeoBam66MQAjT4o6QDsHWDVIVISdaDttLQxxMPr+76jDR40
         n8/6ygK0K17J5z0bZf0Lt8n4NLwIa07Xrp1CfIulRvx5IDTbZ7/4qIPJTqxrUNceoIIP
         c+Jg==
X-Forwarded-Encrypted: i=1; AL+hErFp2BYsH+wqpsKuafXUOMyqYG2McNXB3U3XVggLmyPHVpqeh7h37WP0KEuhB1Ro/DqvvvAifbjqyng9/C0=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uG4iI3EFrepNKU0fWEBi+3c3t42xrp/Z0ZaG0dPMT9j+327m6/E
	6COa1SkbmvDiI8j8rVjKNXXN/8z+frsVq2elsIJCG893fC37ueqMiZXx
X-Gm-Gg: AZFdTZeGOI2J+bIqaRjYq+h0EqUNzTxn74bBtbcqBnehrpyWE17eCZ03cjGrXZXsYT9
	T4QhRGbbZvGLjqEn2DF2XMCJU2hVsYbRoubgDQQ3KMA4BZFaJec41vREoNOYByRZJ/svPx5gA1C
	p6aRcN4wKBku1EnjnkSK7Ua28B7buMlyw4AvPT/9ZXAvjUvXoGIu4ZolFTfcj3Wt+7LFl7jCmH1
	AwEhjbDKhWone4HLjZzCiOw71p6L3imOVPOzyBxufwdQgduC4jq6ASHabxctIKFQ7atoKGP78DV
	DoxIBNij3NH3A0mVOccjULhBYec9B20nD/mg/sGDP+HuznITixdwGoueh0Y8ETxPVK74mP303Mv
	kzIAMd6LFChBfsJuMA3rRnKaAMcvRTi1qRG6mlgMVbIHpiZC3VXaHigZ6nTZlFijIsWPrdRG7vS
	gZN4BahdBBzZAwIyVCcrKKs6KpkwNOZgsLBRiQ+9rsvm9k92dk3gHLdlAzMQRahprGGg9MVNzw6
	gQAN3VetVgpLBy+IphpV9lLERyEBF0eR8wX+7MSfby+02/We/1xEPOqowa98QxCXS2TdGbZsB8l
	aESrMBh/keaLgNoLC1mz9Hx0R6JCwjH3Pqb9JMVa6r4jt8g89sby66ouHMHcuA+HRW6phsK6HNz
	1kNg917a1MOaj6kKO7A85AfaV8i8=
X-Received: by 2002:a05:6214:1c45:b0:921:7897:493f with SMTP id 6a1803df08f44-92453347810mr27021186d6.20.1797504988812;
        Thu, 17 Dec 2026 02:56:28 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:40::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm41777566d6.15.2026.12.17.02.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:56:28 -0800 (PST)
Date: Thu, 17 Dec 2026 02:56:27 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Balbir Singh <balbirs@nvidia.com>, 
	Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
	Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
	Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Suren Baghdasaryan <surenb@google.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Hugh Dickins <hughd@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	John Hubbard <jhubbard@nvidia.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Naman Jain <namjain@linux.microsoft.com>, 
	Michael Kelley <mhklinux@outlook.com>, Roman Kisel <romank@linux.microsoft.com>, 
	Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Jens Axboe <axboe@kernel.dk>, 
	David Howells <dhowells@redhat.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Jan Kara <jack@suse.cz>, Muchun Song <muchun.song@linux.dev>, 
	Dave Jiang <dave.jiang@intel.com>, Steven Price <steven.price@arm.com>, 
	Rakie Kim <rakie.kim@sk.com>, Mel Gorman <mgorman@suse.de>, 
	David Rientjes <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	Wei Yang <richard.weiyang@gmail.com>, linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 26/28] mm/mempolicy: make mmap_lock waits for write
 killable
Message-ID: <20261217105606.500509-7-joshua.hahnjy@gmail.com>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-26-294d43c772ab@kernel.org>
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
In-Reply-To: <20261216-fixes_core_4-v1-26-294d43c772ab@kernel.org>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:03:26PM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> The OOM reaper reaps the mm of an OOM victim after grabbing the mmap_lock
> for read using mmap_read_trylock(). With a writer waiting for the
> mmap_lock, mmap_read_trylock() fails.
> 
> However, mbind() and set_mempolicy_home_node() wait for the mmap_lock
> for write using mmap_write_lock(), so killing the OOM victim does not
> stop such a wait. Consequently, if an OOM victim waits there while
> another thread holds the mmap_lock for read, the OOM reaper fails to
> grab the mmap_lock, and eventually gives up without reaping the mm.
> 
> Let's fix it by using mmap_write_lock_killable() instead, like most other
> syscalls already do.
> 
> This has low urgency, as it requires an OOM victim waiting in these
> syscalls while another thread holds the mmap_lock for read. No need to
> CC stable.
> 
> Fixes: aac453635549 ("mm, oom: introduce oom reaper")
> Fixes: c6018b4b2549 ("mm/mempolicy: add set_mempolicy_home_node syscall")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Looks good to me, thanks!
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> ---
>  mm/mempolicy.c | 13 ++++++++-----
>  1 file changed, 8 insertions(+), 5 deletions(-)
> 
> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index 8d1f9cec580bc..cce6875c06531 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -1591,10 +1591,12 @@ static long do_mbind(unsigned long start, unsigned long len,
>  	{
>  		NODEMASK_SCRATCH(scratch);
>  		if (scratch) {
> -			mmap_write_lock(mm);
> -			err = mpol_set_nodemask(new, nmask, scratch);
> -			if (err)
> -				mmap_write_unlock(mm);
> +			err = mmap_write_lock_killable(mm);
> +			if (!err) {
> +				err = mpol_set_nodemask(new, nmask, scratch);
> +				if (err)
> +					mmap_write_unlock(mm);
> +			}
>  		} else
>  			err = -ENOMEM;
>  		NODEMASK_SCRATCH_FREE(scratch);
> @@ -1860,7 +1862,8 @@ SYSCALL_DEFINE4(set_mempolicy_home_node, unsigned long, start, unsigned long, le
>  		return -EINVAL;
>  	if (end == start)
>  		return 0;
> -	mmap_write_lock(mm);
> +	if (mmap_write_lock_killable(mm))
> +		return -EINTR;
>  	vma_iter_init(&vmi, mm, start);
>  	prev = vma_prev(&vmi);
>  	for_each_vma_range(vmi, vma, end) {
> 
> -- 
> 2.56.1
> 

