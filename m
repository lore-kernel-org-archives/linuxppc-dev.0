Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF10E606A32C
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 07:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=kYxuHrrh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqjNP6yvHz3bZR;
	Thu, 17 Dec 2026 18:39:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::72b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797493173;
	cv=none; b=IR4bVU6Bi/er04T1xc80VelygV4XDhaeZYIyHXeoNy9XfPJJqR4Jn7KwIbCXDAZw/0SbD1ZcX/5G2hMnCjGw9yhrskMfrlPtKlNtIwlzt36MMnNy9Ika8U0ixrspSC4UejAxsqFLd/TCLVGw8UstHb7P4prxqVyH52jeaGxyB1LNTS6XMKhPiWoHPpXz8tLaBgIcTSfqONv9P7Y2k7oFwSMF0oO+D86RNfqVhbZwgpg9JeGJ7+xuG3SeChnQTlS3udrW5THyaufoNPhPOiTe1M/ycWKGe5swdqW3gkmMJBy4vR3aqAe/MMkAX5KKEy8EIiiMeg4yL/WIwCrKz5G3CA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797493173; c=relaxed/relaxed;
	bh=9Q2Tnmv8uwwiIdstefy/3r6j23B3v8boA33dMd+JrDA=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=JrvjFHs2h5joFbncsgUaX67OqInSC2B4wHe2vbmNdNSB+zcMaYFGOfjnXcw++NzIAaEtzCQieL/xKRldX5359hh1O2AEUwImjgWoxAxXtV+hOVHLZykWCli7WczIB9rQmF2fNPt7A/bKTHEU6Z6A6zcpjI25DGGLSXvPEXjx/1SSnKr/99yOhP1FwhacGRBWn2F8MJOsdgK/Iyx8s8fZU5rfOnv6CIrPlEoGxLwNMYmKRiAI8JpbJy3PTGTAbl/ke/NbhJB/XvkAZ3h+8BuGlcBHQTFkCRJByzzO6gOPSi5qY0Y9XVmtbQYlKVmKOniVsB9fWuYUv+O9PacpY2262g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net; dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=kYxuHrrh; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::72b; helo=mail-qk1-x72b.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org) smtp.mailfrom=gourry.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=kYxuHrrh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gourry.net (client-ip=2607:f8b0:4864:20::72b; helo=mail-qk1-x72b.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org)
Received: from mail-qk1-x72b.google.com (mail-qk1-x72b.google.com [IPv6:2607:f8b0:4864:20::72b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqjNN5Zbyz3bYG
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 18:39:32 +1100 (AEDT)
Received: by mail-qk1-x72b.google.com with SMTP id af79cd13be357-94b067cc4bdso71096985a.0
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 23:39:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797493169; x=1798097969; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9Q2Tnmv8uwwiIdstefy/3r6j23B3v8boA33dMd+JrDA=;
        b=kYxuHrrhVF3mucSKF4UQBn43n32lIoG7RfEcJhhwGKC7oyIMMKoiIk+CGr67bGJkHv
         JRRvIIfNEUWLH1oppGj0yaCcDo97X6vc09CKGS3KcONzj+U9rO1nw6+WLCELDUhYJlZE
         DsXTlcQCkVvwvTwihYyTkSANI7Z0Gx+MmsGZeBLRowhi0p46aGgeRgKrOba5V92YL8Iu
         UhKzgNdWbqPLjoM7uuufnut7GmOMohrNx8LYyQkjyi59vEqkocCXDb8k2VVtikW/oW34
         LDLfEBCqCEvGPntEvVD3w5M/4xHNZbZtkpoVdZV2DMhnqWbV4JOGK62PS0QfM9X8T7TC
         dVyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493169; x=1798097969;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Q2Tnmv8uwwiIdstefy/3r6j23B3v8boA33dMd+JrDA=;
        b=A953Gjbn4F2nuLvl2h+5HHFerDmaLFxiQ36XB284jKkXG6fwV8YYlUb161Zp0V7nVp
         6gyB5BueMwMPeqpk/KMRso6SrrhX1pgTtC3kenORq865BhLqUEMECDU9WR6e9M2ALl7X
         0zIVz3R+uXdSWY5dp/EwXurxm5jYZAWbp5cgSVGWBoR8cIT1QFgNiD+eI3eY3LTWOCvV
         xaBE3aevddgrXkZZmgU3GCL1izVY/asvq5nbo4HxCirP9Bh6qHuQLEXes28WRqSLTPlo
         xnEtZu9fCAiI8UIcT5i1bN8d24PnVb4PHjgpkvinVS+2qugNulOyODDXC3yt0cHGqby9
         Stxg==
X-Forwarded-Encrypted: i=1; AL+hErHddeJucSXdiICOylm5HUjSHuWtERuylh2ZXe3pfIgBi4GfwESu+XreftdNCg4vizmdmPT2MFC2Rq8BM5k=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHibxHw/PBJvo4x9rQZa9eEDb0e39EnlD8vHkcnmiQxkzUScUDP
	rhjdfiRL2DJlfRPcDGnCXJQBYWWQBFaaUAuGgmLBttNoRcBwPPwcn8x0GDImVZm0xN8=
X-Gm-Gg: AZFdTZfBvgh9GGc3PbzGMAanILV4pKf2nTHMy2i/3gyZhJJMZUWJWEf/J2Lfxtl/Mug
	YQNso7uaPe/TNJb0K3jjcDJbpkRnMxUNHwY14N7ie6XYmqS5kxCSQ7KnJWQ0yYLEo86QhgExGKu
	0lBwhhXv7lhBIoom/lq5ZH9wL6HlJqIV7ZUiIGyLyjtMFjvBrV87nIE9+7uG7SsosGLDcSAK/Vq
	W/Zq40hObKcnECnBEycaZzVdZ50XT23t+Cz5qv/a58L6vSDsOEPdhBNJoNPbChahOO1MlOwm0xK
	Tf8SV+lbVZD42sypKxya//L5KXJ3ee4BhHOAuvD87p5UgeX5VwnaOQ+0k5yu9ucmTTXTRZg2wNr
	FSxhuuIdYVFhmxXj90JNaK2yud26TsvwEPD/mGx256keK3TFge1LtNtCOh40rf1YPwWBCv39/6m
	rsqaclrJT/RZjyK05dlgePZu3k5wqiW4V6CUveEf+zd3Yek4dzxRMKl38HH6PrqgsCHrIz4NIUP
	ZQm+IxpUkjjnz/asw56Cpu9UgQHcGbTSHH3gkB7Fenu84hedUdPZaEiSeocQtIG8gtssVNmpOIn
	+OWvym9N866h4fKfvCX2cYMpaeG9IWIiMUua66BVS98a6RbIsdwoRMn5UUvXjh0yLLnM3iLGKNd
	dStbIMSjSOLpLeDht5RJnOe8nVG8=
X-Received: by 2002:a05:620a:29cf:b0:949:7069:3fa6 with SMTP id af79cd13be357-94f1384b239mr150974785a.75.1797493169069;
        Wed, 16 Dec 2026 23:39:29 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581b1bdsm38132986d6.25.2026.12.16.23.39.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:39:28 -0800 (PST)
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
Subject: Re: [PATCH 19/28] mm/shmem: don't splice zeros for a hole filled
 by a racing write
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
In-Reply-To: <20261216-fixes_core_4-v1-19-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-19-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 02:39:27 -0500
Message-Id: <179749316743.2329398.6992676448439197861.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> When shmem_file_splice_read() finds a hole, it splices the zero page up
> to i_size. It runs without i_rwsem; therefore, it re-reads i_size after
> looking up the folio. If the file was truncated concurrently, it will
> not return zeros beyond EOF.
> 
> However, a concurrent write can fill the hole and grow the file after
> the folio lookup. Consequently, we splice zeros up to the new i_size,
> within the hole's page, instead of the data that was just written,
> although these bytes were never zero: they were either beyond EOF or
> contained the new data.
> 
> For example, if a file was grown using ftruncate(), a reader racing
> with a write that crosses the old end of the file can end up with zeros
> instead of the written data.
> 
> Let's fix it by limiting the zeros for a hole to the i_size we read
> before the lookup.
> 
> This has low urgency, as it requires racing with a write that both
> fills a hole and grows the file. No need to CC stable.
> 
> Fixes: bd194b187115 ("shmem: Implement splice-read")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I was really confused reading:

shmem_reread_isize(...) {
   if (folio)
       return i_size_read(inode);
...
}

I was thinking there had to be another race condition here where the
folios get replaced in the middle of an operation.

Found a truly contrived scenario:

   Reader                   truncater
   get_folio(folio_A)
   folio_unlock(folio_A)
                            ftruncate(...) # detach folio_A
			    pwrite(...)    # attach folio_B
   i_size_read(inode)

if folio_A has i_size=1 and folio_B has i_size = 4096, then
we'll read beyond folio_A's i_size and get 0's, when folio_B
would have had data.

The race condition is so stupidly narrow it can only happen
inside VMs - but i did reproducie it w/ a kprobe to simulate
a vmexit.


I think you can get rid of shmem_reread_isize() and just do the i_size
read just before you drop the folio lock and put the min() case in an
else block.

have to do it in both shmem_file_read_iter and shmem_file_splice_read
annoyingly, i don't see a clean way to generalize.  So this probably
replaces both commit 19 and 20.

-- 
Gregory Price (Meta) <gourry@gourry.net>

