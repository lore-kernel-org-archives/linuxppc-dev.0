Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F4C1606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 05:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsepTwRY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtjsD32wgz3bb6;
	Tue, 22 Dec 2026 16:11:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797916288;
	cv=none; b=JEQgw45GEFuXLMEdTCXyfxFA4K7mehFkUOSvqUfxktAMn/QjJi4SngWqg3HUMlekWYVAcoMLuHrdbBCwqhAEP+6eivFIyLLpDYLjpgzk7Rm06gUjT3JgrmxvQOsxsi6G+9wBqIEXsb5aAWYERM3M9BJ6fMYsqJqLdarpCnCMfbYiYBmZOFUoXYMMkRSTpa3f3+RH+ab6F0ySBaWrIv2dN1xLDQYuSBlQKNTWwu3ih9CHsK0r2cicihBahCb2RITYxB52dYZbTyPG+R0W83KWwSyGahoX+128Tufrm4lOEPRO6DKuWzzBj1h6jNtY5bUOeO5dpMoazIhtubH9+mVjqw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797916288; c=relaxed/relaxed;
	bh=m4EdY9U8AOQcXHktDo7AfxDJKHS09s/Kf4AmAgmF81A=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=JcDneb0U1qqdhiDWm63TRipmfyX8NuF7hIbUwhD2igQxymdQkvY2yoFhFbApmHkfmEc1Mq9ZnoFdoLrwR87vkLirqIbCmbj6dsT2S+pAqjTE8/nGLIMrOW2nJO2uOFvEGq7EaOLfJZd5c31tVX8ccHHgMQoG0aJiuD7HNqdEtNz5885cQxFmrXejNzhSw5NQ9Mm76i5lwmUDUTY+RlMB4WRPre/ZR7jOL20i2jju+fpGujQ08waxh1kar0+t0UUoKsJFR2RTLVzpMywrDPstXko4RMWs2Mb1x2y/jRuCUcwgHN1UcDeh9BkvjSy4RrE52q8cib5HhbtCi653g/ueuA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsepTwRY; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=baohua@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsepTwRY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=baohua@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtjsC30zNz30hg
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 16:11:27 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B93294511A
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 05:11:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A136F1F000DD
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 05:11:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797916284;
	bh=m4EdY9U8AOQcXHktDo7AfxDJKHS09s/Kf4AmAgmF81A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gsepTwRYE5UjxGU3aUmryzlVaAT8XOAPCnLCiw0g6xyiFsxBsMhU6CB2vVfz7Nmn7
	 tdmJyNd/OnWf8I7fAc084ssU2OhhpUKOCmTsYwL3e7KwRLhWlXYCkgt+WPqjXAv7da
	 wqN9HOJgPSdQjC4nvJEcygpURaIXyzWWS6ypEbgikDrTzd8F3pXh8LTvYsgF/HDlne
	 gWXC9Xq5EBe5klrWSbhWsSstKcvvGtrbpZS3zQEnQxdCF1BY1CwingpmZEq9oEvlp5
	 QdaHZ9nDU1+mk3e9lFQvB9VjDKIutMcH1Vh2hos4MrJEbszzC0lu7TZcpBXqPVd4+c
	 1ZopgUimMDrZA==
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-954564905e3so35869685a.3
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 21:11:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGI5doKFb87rBD6h2snbuX81mzvLczd2lOkZ7fgdL21zCYjp3fMwn7M39ONYVoz5yxDlL8V90z8n23zHyM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFWPu9de5YH0ZrrawYIkxd2/OYbzHUGiJ/dx8OhDjWJgxF8JTd/
	GYvYdhuR+YDvTN8qqpmIgbOvlpDUZDKyROzNAc8L1GaqSbtC80ViYVXaHcjDYlMCXHHlpOOwFhg
	18xmv6VG4DEJobQBf6CKcsGxijntrZV0=
X-Received: by 2002:a05:620a:4091:b0:94c:8fef:6d5b with SMTP id
 af79cd13be357-9562b93e29cmr140910185a.36.1797916283336; Mon, 21 Dec 2026
 21:11:23 -0800 (PST)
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
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org> <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Tue, 22 Dec 2026 13:11:12 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4ykLggjWf-+a1tjJG15DrTk2tVSS41n5+5YVCDpyo6TVA@mail.gmail.com>
X-Gm-Features: Aa3M54qEfkJR8pW0xMIr0eAWAOzPTLgJOIqiwsfRfxAHu1g9n85Kx8IvqxUDD-4
Message-ID: <CAGsJ_4ykLggjWf-+a1tjJG15DrTk2tVSS41n5+5YVCDpyo6TVA@mail.gmail.com>
Subject: Re: [PATCH 15/28] mm/huge_memory: deposit page table before mapping
 the PMD in UFFDIO_MOVE
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>, 
	Xiaokai Ran <ran.xiaokai@zte.com.cn>, Oscar Salvador <osalvador@suse.de>, 
	Dan Williams <djbw@kernel.org>, Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Suren Baghdasaryan <surenb@google.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Hugh Dickins <hughd@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Naman Jain <namjain@linux.microsoft.com>, Michael Kelley <mhklinux@outlook.com>, 
	Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Anshuman Khandual <anshuman.khandual@arm.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, Jens Axboe <axboe@kernel.dk>, 
	David Howells <dhowells@redhat.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
	Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
	Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, Mel Gorman <mgorman@suse.de>, 
	David Rientjes <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	Wei Yang <richard.weiyang@gmail.com>, linux-fsdevel@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 4:07=E2=80=AFAM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> When mapping a THP through a PMD, we must deposit the page table before
> setting the PMD. On ppc64 with the hash MMU, the lockless hash fault
> handler relies on that, as it will use the deposited page table once it
> walks the PMD. Note that ppc64 has proper memory barriers in place to
> make this work correctly.
>
> However, move_pages_huge_pmd() sets the destination PMD before
> depositing the page table. Consequently, a concurrent hash fault can
> dereference a NULL page table. An unprivileged user can trigger this
> through UFFDIO_MOVE.

It would be nice to include the oops message here, if available.
Perhaps Gregory has one? Either way, it's not essential.

>
> Let's fix it by depositing the page table before setting the destination
> PMD, like move_huge_pmd() does.
>
> This has medium urgency: it can crash the kernel, but only on ppc64 with
> the hash MMU and 64K pages.
>
> Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

Thanks for the fix!

Reviewed-by: Barry Song <baohua@kernel.org>

