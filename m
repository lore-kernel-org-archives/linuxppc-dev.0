Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 492B3606A32F
	for <linuxppc-dev@archiver.kernel.org>; Sat, 19 Dec 2026 13:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TtSYeVUZ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4js5Xw50Y0z2ynW;
	Sun, 20 Dec 2026 00:51:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::81"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797688304;
	cv=none; b=Nw2EhQxD3C5edl0NTzoc2zq6xCxfGs7ads6rkTImlVXLKK1nDbUQBMMtAdWAXWNrOnjHrGBgpQ+dkkTiuGqBLmlNnwVtHq7iS7xebfGUsmg1SZbq156+bvH94KJq3y9n8ILyqFIsTquJXS+pQTRWNCAHA5i+hee+zs7xN1wFs9FDpFCzRHap15lkzmGxdB1YLUmguUctRbKqLzqYz/x6sl2lMfMIaWpES8njiGAgQrZ/HymZyZxChIAFE+Ty5Z3BGWObeC34e0xKeMgHZ4f+9+qaJ/tl7fxWMRgMq4miLogZfrOcAMHpxn1i8RknONTBKd5E6kjLavgre3pm/pjvVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797688304; c=relaxed/relaxed;
	bh=Iop2Vzp1s4YWDXxF7+kzSwNxpBnItjS+MvQ59tGMm5I=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=QWqhnC5Gb4zbErzHnWx/o/CoKMgEyhW9aW2sjXHodag/m29s6VU8PdVC8YRNXrYLvHZWvEMq+61fl+ETPb2K2InGaEgkq7hX6VnlFHVOpYfnbgwQMY6//TmHYd6yQyHtkMNH/SZT6SD4zjZqTL8eyoC/UNjKL//WjZz2Km6uKwoZdsJikLBCjCY2lkNAreqdoxl1FZXXhSiqGolrL3WienfpOzXi9yKBL0KG0OOMz/YNZcrgjWZ0U2/nzff7C5v+UlE8Cw2L8esXEv+Kd7mHgRAo/GLi72Ym/kbEyTgvXXYRfT36lbrOvHBEztctU6MJVUenWs336YX2enwrdXxAgQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TtSYeVUZ; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::81; helo=mta0.migadu.com; envelope-from=lance.yang@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TtSYeVUZ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::81; helo=mta0.migadu.com; envelope-from=lance.yang@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-129.mta0.migadu.com [IPv6:2001:41d0:1004:224b::81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4js5Xq3vf1z2ykX
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 00:51:37 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=W56Csj8xLG5X32CCpba5O/5cDk4uDOm93dC6CtBVqmo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797688279; v=1; x=1798293079;
 b=TtSYeVUZEJ/j87YZjEif1j3+O+cnhurbgzCL6N+tB1pQob/2UWsdgvDIybMjR2C+dzT5W2eh
 7z5Sfm4FaoxdQx4sCJcDAT5MBPdirRbcDVP8lo1UE8lf44Q5ZxKTu/V+eMmK0WTA9dvb2S0BQLZ
 OoIqPKhKbV8NYwblbzzTnfx0=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 358cd04b818577d7;
	Sat, 19 Dec 2026 13:51:18 +0000
X-Mizu-Trace-ID: 358cd04b818577d7
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: david@kernel.org
Cc: ziy@nvidia.com,
	matthew.brost@intel.com,
	joshua.hahnjy@gmail.com,
	byungchul@sk.com,
	gourry@gourry.net,
	ying.huang@linux.alibaba.com,
	apopple@nvidia.com,
	akpm@linux-foundation.org,
	balbirs@nvidia.com,
	yang.yang29@zte.com.cn,
	xu.xin@linux.dev,
	ran.xiaokai@zte.com.cn,
	osalvador@suse.de,
	djbw@kernel.org,
	ryabinin.a.a@gmail.com,
	rppt@kernel.org,
	peterx@redhat.com,
	surenb@google.com,
	chengming.zhou@linux.dev,
	hughd@google.com,
	jgg@ziepe.ca,
	jhubbard@nvidia.com,
	ssengar@linux.microsoft.com,
	wei.liu@kernel.org,
	namjain@linux.microsoft.com,
	mhklinux@outlook.com,
	romank@linux.microsoft.com,
	airlied@redhat.com,
	kraxel@redhat.com,
	baolin.wang@linux.alibaba.com,
	liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	anshuman.khandual@arm.com,
	vbabka@kernel.org,
	mhocko@suse.com,
	axboe@kernel.dk,
	dhowells@redhat.com,
	willy@infradead.org,
	jack@suse.cz,
	muchun.song@linux.dev,
	dave.jiang@intel.com,
	steven.price@arm.com,
	rakie.kim@sk.com,
	mgorman@suse.de,
	rientjes@google.com,
	aneesh.kumar@kernel.org,
	shikemeng@huaweicloud.com,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	vivek.kasireddy@intel.com,
	ljs@kernel.org,
	richard.weiyang@gmail.com,
	linux-fsdevel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 04/28] mm/migrate_device: reject unaligned ranges in migrate_vma_setup()
Date: Sat, 19 Dec 2026 21:51:07 +0800
Message-ID: <20261219135107.41868-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261216-fixes_core_4-v1-4-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-4-294d43c772ab@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, Dec 16, 2026 at 09:03:04PM +0100, David Hildenbrand (Arm) wrote:
>migrate_vma_setup() computes nr_pages from the unaligned start and end,
>but then rounds both down to page boundaries.
>
>If "start" is not page aligned, the rounded range can cover one page more
>than "nr_pages", and things will start to go south when filling in the
>array, as we would write past the end of the caller's src and dst arrays.
>
>All in-tree callers pass page-aligned ranges. Let's make sure nobody in
>the future stumbles into that by just rejecting unaligned ranges.
>
>Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>---
> mm/migrate_device.c | 7 +++++--
> 1 file changed, 5 insertions(+), 2 deletions(-)
>
>diff --git a/mm/migrate_device.c b/mm/migrate_device.c
>index 4f2f9f5576005..07bf84f6a8f38 100644
>--- a/mm/migrate_device.c
>+++ b/mm/migrate_device.c
>@@ -723,6 +723,8 @@ static void migrate_vma_unmap(struct migrate_vma *migrate)
>  * Returns: negative errno on failures, 0 when 0 or more pages were migrated
>  * without an error.
>  *
>+ * The start and end of the range in @args must be page aligned.
>+ *
>  * Prepare to migrate a range of memory virtual address range by collecting all
>  * the pages backing each virtual address in the range, saving them inside the
>  * src array.  Then lock those pages and unmap them. Once the pages are locked
>@@ -785,8 +787,9 @@ int migrate_vma_setup(struct migrate_vma *args)
> 	const struct vm_area_struct *vma = args->vma;
> 	long nr_pages = (args->end - args->start) >> PAGE_SHIFT;
> 
>-	args->start &= PAGE_MASK;
>-	args->end &= PAGE_MASK;
>+	if (WARN_ON_ONCE(!PAGE_ALIGNED(args->start) ||
>+			 !PAGE_ALIGNED(args->end)))
>+		return -EINVAL;

Makes sense to enforce page alignment :D

Reviewed-by: Lance Yang <lance.yang@linux.dev>

