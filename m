Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78938606A32C
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 07:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Kf0ydkm0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqjTY1P3Jz3bZs;
	Thu, 17 Dec 2026 18:44:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::836"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797493441;
	cv=none; b=OvWyN40W8l2H+12DfyoW+UwrkFlxEgwMMLb+z7dcFWKJjFRLa8QpFK1nE74XDNAZ6Jfu0c645hgh4mxvnC6SDuXTU2DZMqnf+2Q3CH+BZFJvcc/XYe94DkU6Hz1FbJT7bMmLJponuJy+voRkpeOluD4s1Bq86k8LbnjJiUy9aeXjGSVmPZM2XI+lTg/druJ/ov4F6ER1UVD2PlxK7Z3U6Ver45XoF6knanNfSwDFYUkPzxTtlrRBesFBjHgKuJReBnZFJfnxU+hMAAFu1F4txW/Ot9vW/vkAin74tEXD3J5iNX0uWZ4bBOCzodJ7Pv05wEtEaVQy/JjuBGGT0U1GZw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797493441; c=relaxed/relaxed;
	bh=6BIpc5ppcs3sEkr28F9NDgVZvjbakQtqwULzDmvfECI=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=cymTuJQHfrRznTWc4h8HMfPxoG1skSbOpdfB//j9MIM0NzoIfg4/cR8oooQrgjGehANSpfMeVRp0Jk8uHBldyHxNmHres7tGRNP69ha3QlrnaSeK5j+LGRgjxJa/v9YqZwmB26Sqp07iv/vS68E/D3sWaZvtjOZSVycfn6GTwJw3W8ELXXMyj7868zEw+rrDvpx2y/z1CWcKlh6lbcmZix0yZfwTxr4ebIby5kVoZzuwmA6mozccDRjL7ID05HqcSrsPViHV1N8ZaHnY4H7MO8eXaIaD53kp20XkZ2FxFGQW+XdhR/NYx2a6d66XExlqJXzTdL/B1U0SmRv9ReBJcA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net; dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Kf0ydkm0; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::836; helo=mail-qt1-x836.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org) smtp.mailfrom=gourry.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Kf0ydkm0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gourry.net (client-ip=2607:f8b0:4864:20::836; helo=mail-qt1-x836.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org)
Received: from mail-qt1-x836.google.com (mail-qt1-x836.google.com [IPv6:2607:f8b0:4864:20::836])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqjTX2HLLz3bZR
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 18:44:00 +1100 (AEDT)
Received: by mail-qt1-x836.google.com with SMTP id d75a77b69052e-5604006459aso4075771cf.0
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 23:43:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797493437; x=1798098237; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6BIpc5ppcs3sEkr28F9NDgVZvjbakQtqwULzDmvfECI=;
        b=Kf0ydkm0/poqufVsuWzohEDtl3sUUv1J0YlAhQs7N8dDySxMhQmDQsEt87Epl64Cr/
         ue9lBkMkYPTJ0GYau5U2jo4iTqFNSKe0SZcZJQoZBQFuw6bbGC0GtCEbTGNCREPorO6u
         Ql/f1EY8w58umzG9Wx7gr200bWgdd/3WOh6had4ziNwgVUBz25ooN2UEtx5yTxmpHDiS
         tGHjncM6xxPn8zZrxL7lA8fdA60HQc35Fwb3L/jPc7WXWtPMYHcp88DjMzBVp6byjG6m
         aj5eh0v6AYHQyOfgle5wwIMt/KRn7vDLlYeCkKgPtLpPRkRZrjrN0SCdpC0uUmkHWdOJ
         VLjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493437; x=1798098237;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6BIpc5ppcs3sEkr28F9NDgVZvjbakQtqwULzDmvfECI=;
        b=s9d+LFJncpVygpL1cpRnWdCbtu61s+VVuXnLAhS+cl/46oYFC1gxWYzhlcy4JS3e2n
         Q+VZ/RfMuECS5W5XCb2TqLR0fijCq+t2D1gk1M7S2L+MWndoaD5WojIx7aSJ/7dZEmsJ
         spDJVx4Zk5LOIKW5g6PRxaoaMRROLuHJsGH11h4gZ0bzuRCI3tfWpiLx1z1/Om5gAqld
         7yahF5027fmQLoQenqxTX1eom9yvRFJbC23vdK2wmht3TyFoMO/cjeFtujDKPA5yLxmw
         4u+as7gbT+uCd4ka9KiOXbn/qQOKNRgGMNXTMJ8udRlBrNnRJuL7a+dyhElIoVfP1vaI
         6CTw==
X-Forwarded-Encrypted: i=1; AL+hErG/tkL/v8cjJZFoJ6iFQKudFZkvnKlnM/Mi1xpEwVYni0W15shHkTm8f9dQcM2wDtiukt7yoGbFXrGat5M=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uF0UxuJIytbNuukvsDrC971dmqgxez1c77GfqFHtfH2m6C8dMd8
	U4W9gNQMzRxng23NZPU5rjdfrxK4YmWNYTL8GurgRAY1FohOqwdeDburheZeh0Pmp4g=
X-Gm-Gg: AZFdTZfmfczTnZilWoOhU/zxm6//PeHSFZiTfjFbHLZZIjlHnTE5w7Xs5MZda2p0oQe
	F0ng9Mhhfh7VOO1D8+tcOpmhctFGMHRZgpeEkADqi7+1t/GJzHYwBoDGW6ztogCpLzj1QfZJZKh
	KkPR+xgWP09b6oemMAwJ/hxbpJQZDZOStdnquA1j8089j6rfa2iqlqUp9vQeu3PVAOBAu6MfRcS
	rY6tWHGJIHeIibb3WWMXx7HLCyyou5tu83cXK4ehrYzvoT4HHIiJ6QfjX9H2pBiJLTOhM1qzrIi
	hUjfEmmwk7Mekkc02vRIc5ua86agOQwOMh67VnfNOtXxAz3qzwh8MGWFyH8hkWMFUFfDvjVENQR
	bpePQ0XxC9qe6k6jn1h5vcAZUqeYXSFnBE5x0cgeBT1k0seNg1yrCPI4j132i8gJA2rx/ipXlIi
	tAi+Ug0lUgrxq6BLoW8w0PnkeO+lUvF16SR1+bZt7d6EO3d3nHYvJRzYzqY0UUOGX9KfA0k2kWQ
	AMxuB+zwrEZt+NJABa6sLJrzsjqlnmc31QfSEXpC6U1Z1GI6MtfUhdPSoz7YNEIK/zkbjpMaEqu
	b7gT0xLm8Iz3ep6dDhyDR5hTwcln1CVeKx34BEf8z+7SX0YWyG42XbAksppJDVJ5adVEM7Adql6
	RJdYhGvu0zjH+LMZYLj78vpGR9ac=
X-Received: by 2002:a05:622a:7e09:b0:55d:2e72:1a03 with SMTP id d75a77b69052e-56050aad391mr10350591cf.27.1797493437321;
        Wed, 16 Dec 2026 23:43:57 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e08702fsm39016331cf.7.2026.12.16.23.43.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:43:56 -0800 (PST)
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 20/28] mm/shmem: don't read zeros for a hole filled by
 a racing write
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-20-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-20-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 02:43:55 -0500
Message-Id: <179749343573.2329398.12160304307245022865.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> When shmem_file_read_iter() finds a hole, it zero-fills the buffer up to
> i_size. It runs without i_rwsem; therefore, it re-reads i_size after
> looking up the folio. If the file was truncated concurrently, it will
> not return zeros beyond EOF.
> 
> However, a concurrent write can fill the hole and grow the file after
> the folio lookup. Consequently, we return zeros up to the new i_size,
> within the hole's page, instead of the data that was just written,
> although these bytes were never zero: they were either beyond EOF or
> contained the new data.
> 
> For example, if a file was grown using ftruncate(), a reader racing
> with a write that crosses the old end of the file can end up with zeros
> instead of the written data.
> 
> Let's fix it by limiting the zeros for a hole to the i_size we read
> before the lookup, using shmem_reread_isize() like splice does.
> 
> This has low urgency, as it requires racing with a write that both
> fills a hole and grows the file. No need to CC stable.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/shmem.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

to make it easy - auto-generated by my testing harness

the comments are slop but the code is straight forward.
It just deconstructs shmem_reread_isize() into the two relevant spots

this passes all the reproducers (patch 19, patch 20, and the race i
mentioned in my last email)

-- >8 --

diff --git a/mm/shmem.c b/mm/shmem.c
index 8b0bd5ae8804..f6c1c18f5bdb 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -3728,18 +3728,6 @@ shmem_write_end(const struct kiocb *iocb, struct address_space *mapping,
 	return copied;
 }
 
-static loff_t shmem_reread_isize(struct inode *inode, struct folio *folio,
-		loff_t isize)
-{
-	if (folio)
-		return i_size_read(inode);
-	/*
-	 * Without a folio, a write might have filled the hole and grown the
-	 * file since the lookup: don't return zeros beyond the old i_size.
-	 */
-	return min(isize, i_size_read(inode));
-}
-
 static ssize_t shmem_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 {
 	struct file *file = iocb->ki_filp;
@@ -3769,6 +3757,15 @@ static ssize_t shmem_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 			break;
 		}
 		if (folio) {
+			/*
+			 * Re-evaluate i_size after shmem_get_folio(), since
+			 * reads (unlike writes) are called without i_rwsem
+			 * protection against truncate. Do this while folio is
+			 * still locked so a concurrent truncate + extending
+			 * write cannot detach this folio and grow i_size past
+			 * its valid data.
+			 */
+			i_size = i_size_read(inode);
 			folio_unlock(folio);
 
 			page = folio_file_page(folio, index);
@@ -3781,13 +3778,15 @@ static ssize_t shmem_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 			if (folio_test_large(folio) &&
 			    folio_test_has_hwpoisoned(folio))
 				fallback_page_copy = true;
+		} else {
+			/*
+			 * Without a folio, a write might have filled the hole
+			 * and grown the file since the lookup: don't return
+			 * zeros beyond the old i_size.
+			 */
+			i_size = min(i_size, i_size_read(inode));
 		}
 
-		/*
-		 * We must evaluate after, since reads (unlike writes)
-		 * are called without i_rwsem protection against truncate
-		 */
-		i_size = shmem_reread_isize(inode, folio, i_size);
 		if (unlikely(iocb->ki_pos >= i_size)) {
 			if (folio)
 				folio_put(folio);
@@ -3955,6 +3954,13 @@ static ssize_t shmem_file_splice_read(struct file *in, loff_t *ppos,
 			break;
 		}
 		if (folio) {
+			/*
+			 * i_size must be checked after we know the folio is
+			 * Uptodate, and while it is still locked so a
+			 * concurrent truncate + extending write cannot detach
+			 * this folio and grow i_size past its valid data.
+			 */
+			isize = i_size_read(inode);
 			folio_unlock(folio);
 
 			page = folio_file_page(folio, index);
@@ -3966,17 +3972,15 @@ static ssize_t shmem_file_splice_read(struct file *in, loff_t *ppos,
 			if (folio_test_large(folio) &&
 			    folio_test_has_hwpoisoned(folio))
 				fallback_page_splice = true;
+		} else {
+			/*
+			 * Without a folio, a write might have filled the hole
+			 * and grown the file since the lookup: don't return
+			 * zeros beyond the old i_size.
+			 */
+			isize = min(isize, i_size_read(inode));
 		}
 
-		/*
-		 * i_size must be checked after we know the pages are Uptodate.
-		 *
-		 * Checking i_size after the check allows us to calculate
-		 * the correct value for "nr", which means the zero-filled
-		 * part of the page is not copied back to userspace (unless
-		 * another truncate extends the file - this is desired though).
-		 */
-		isize = shmem_reread_isize(inode, folio, isize);
 		if (unlikely(*ppos >= isize))
 			break;
 		/*

-- 
Gregory Price (Meta) <gourry@gourry.net>

