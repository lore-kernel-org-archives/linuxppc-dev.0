Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7DD606A32E
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 10:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=FtCATwT+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrPh264KHz3bcf;
	Fri, 18 Dec 2026 21:55:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797591330;
	cv=none; b=BfqooDrWKfiEG0vjDtmn4fzooAnvuruHO/7tVlX9xFrqP2Z+8tTh+JHbC1TMQ94VWQF12LBh7CtwUOLRGXdWdaU6GAFaSNOgi8uOTcOHn+9MI3p6iWuNBPHy7bPRG5ahxts7GPkrsE+ckC7105azlnMkvf20twkxhhoI+yIqT4YxpoUaq+aGlcd6zcZ+dQYJm6kPaWYbO6WA+RZSkDXe1QbXTALooUBdPSKAvKCkVWolmALI6GF0VO7OtajHhTwwUtvQkDXZyoVwW9RlxKoNkJSXuFxzGWOS4yW68Nuk4E0kcHaTe0rWWNA8L0XRjw/D+WQGObPyxPBtOpEtqaAhYg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797591330; c=relaxed/relaxed;
	bh=C7i8FZRVvsmkqQAIN7GkFb2/QrQO9P4kVz+70QnyafM=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=kI/+PvfyfBNIKvufucheotu/3oeGSApg9UmbX2vvaaDgun3rHZTwFo419iO+habemoCiwlorUdLLR0G2sZbDp9EqyoCTMO3G9UQSisHX2C96JUTdazvv5Ny2f/eA1HoP9I1CEmG/xbvdSH1biabwNY1khH1I6eAUPECWzPjA9MEB5YW1zQc2yk6i/NrScdT8ePzEBiqmut6+VJU9K2i5Fu9E9zSPPI5X9frIVL248LtyDUNsbgCIZ5DjB+Wv7kQDmCuf/Ri3kRl1STuStzkbT4/XoAcbQHprWgAQAlBWuKrzuvRvZyAbcVxqLessZiC9pou/ZukQ5K01kUFzebAVSA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com; dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=FtCATwT+; dkim-atps=neutral; spf=pass (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=yeoreum.yun@arm.com; receiver=lists.ozlabs.org) smtp.mailfrom=arm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=FtCATwT+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arm.com (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=yeoreum.yun@arm.com; receiver=lists.ozlabs.org)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrPh00WKbz3bbf
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 21:55:26 +1100 (AEDT)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5EB28143D;
	Fri, 18 Dec 2026 02:54:51 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A9EA93F86F;
	Fri, 18 Dec 2026 02:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797591294; bh=ZummpuNMj/fi0euRP9+JTfu6udDD0DIE4VZPGq0XZV0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=FtCATwT+6/a9oKaEYyrOG/9BIbcgz1NNc8VNVA8ZORM/k/dBLXGwHS3c69YALKwGB
	 2+JykTL/cyllkGeDgOgCA9gYg9vgimu3zjR6kDdUe17ETJAmZ4vvWAV4dSSQk580fc
	 KiPXj38AcOBRestfUxUYppHgRn183SWQV9hhSRM4=
Date: Fri, 18 Dec 2026 10:54:44 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Balbir Singh <balbirs@nvidia.com>,
	Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>,
	Xiaokai Ran <ran.xiaokai@zte.com.cn>,
	Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>,
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Hugh Dickins <hughd@google.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	John Hubbard <jhubbard@nvidia.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Roman Kisel <romank@linux.microsoft.com>,
	Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>, Muchun Song <muchun.song@linux.dev>,
	Dave Jiang <dave.jiang@intel.com>,
	Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>,
	Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Wei Yang <richard.weiyang@gmail.com>, linux-fsdevel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH 13/28] mm/gup: stop populating on a fatal signal
Message-ID: <ayUQ9DOvNVAOdTAc@e129823.arm.com>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-13-294d43c772ab@kernel.org>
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
In-Reply-To: <20261216-fixes_core_4-v1-13-294d43c772ab@kernel.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Yeoreum Yun <yeoreum.yun@arm.com>

On Wed, Dec 16, 2026 at 09:03:13PM +0100, David Hildenbrand (Arm) wrote:
> __mm_populate() ignores errors when populating if ignore_errors is set, and
> simply continues processing the next VMA.
> 
> That includes -EINTR, which is returned on fatal signals. Consequently, a
> killed task continues with all remaining VMAs, getting -EINTR for each of
> them.
> 
> Let's just stop on -EINTR even when ignoring errors.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/gup.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/gup.c b/mm/gup.c
> index c7fa85a4e71df..39eb0eb01b67e 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -2069,7 +2069,7 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
>  		 */
>  		ret = populate_vma_page_range(vma, nstart, nend, &locked);
>  		if (ret < 0) {
> -			if (ignore_errors) {
> +			if (ignore_errors && ret != -EINTR) {
>  				ret = 0;
>  				continue;	/* continue at next VMA */
>  			}
> 
> -- 
> 2.56.1
> 
> 

-- 
Sincerely,
Yeoreum Yun

