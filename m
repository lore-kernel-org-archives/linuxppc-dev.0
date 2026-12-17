Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C145E606A69D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 08:46:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=tBHTB03g
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqksh3m5Kz3bcy;
	Thu, 17 Dec 2026 19:46:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::82b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797497192;
	cv=none; b=JLOdV1yQNba1/7K1RB8xbuK3Xccgu+bixzJhUTvG+0Fz/H9AFjKuBHOIFE9QpbH9H+S+LVo01uf8GSkzZI3DN6oejNSRvqP2PpZhjwF0h1EKgj3e6983B/Pk1i6LWjhBAQr45DqO5T4CKhl8Iq39Nzj+ZKNAiqLEw4iQqLW1pQlMq3rwiW5ISSOcyqiKNbNcK7ohw9OH0FbULdRu/4F392NtbsWiEmEmReLeLhpMpKdHbIhk740GYeCodBWfhuops3f4MezVP7Gb6neI6bA+hvocouyHMxrsXW/3szFD262gU7jKiagmQSxNjxHgzqZXUTKJjNRxTao83VtreFq8Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797497192; c=relaxed/relaxed;
	bh=YLhgqHa6CZtl6HEi40OTHdN5NFt16czUoXkd5+y35sA=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=dTrpv9gzwdik2j3IHgYSzme5Hc7ByBamBDDdgZzNxIGC7CeWwjh2CBcaE3sZlgbtsgMqazMFeMlsqCM/bEKiKar5424kSDut3fn39B3A00HCBzIvojREIrovyIzvTUvF6yQN7BX2Zf2pzlJUc4eKNOTeSq/n372m/6QnpJ6EN/OSyrnwXrqABtw5PCDoWZO/SVyoGRpY/g1LcHfo0xFXtlTqhn0C/Grqi2nOKMDVlWSGzUQXCPhErTjJ0GLS4tGiwXKgy0VrejkKjTK5mHGbNr4WZbeDfhgvb7pERHkEfAMj9XaqC6mGzUKJYeGdQii33Bikfn1KbApyGW8T7ywXQA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net; dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=tBHTB03g; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::82b; helo=mail-qt1-x82b.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org) smtp.mailfrom=gourry.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=tBHTB03g;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gourry.net (client-ip=2607:f8b0:4864:20::82b; helo=mail-qt1-x82b.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org)
Received: from mail-qt1-x82b.google.com (mail-qt1-x82b.google.com [IPv6:2607:f8b0:4864:20::82b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqksg41ZKz3bcP
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 19:46:31 +1100 (AEDT)
Received: by mail-qt1-x82b.google.com with SMTP id d75a77b69052e-56036ab118dso7285801cf.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 00:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797497188; x=1798101988; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YLhgqHa6CZtl6HEi40OTHdN5NFt16czUoXkd5+y35sA=;
        b=tBHTB03g+WVW4SI9eSYMXnOaB8+SxZdP0TzMNIw6+FEBSS+TypgfSJFE/+/tLIaeui
         X4T9yqJQIXB64g9/KhbbMZK0RnQe33oYquNzDPgcV3NoblYeTrhUwn1GjZguemmQqKux
         KPhfLIgwpfrGif2D0Z92OevBKYaLvArN/mWiNsRruQqYgWevhmi54+0Qnt8obesJ0aKa
         +I8/1fPA7kzW9YSkenOqjR/OimvE6vuwhhFvdtymG2RjhJZdFLlFLu7TByImMGqNrLoU
         siijljY8uok4vHDSILxxYqOQE8tIK/3qKK4lQw01Lj6cIt5FOuHrCiAe/HaW9hMJsOxE
         Z3Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497188; x=1798101988;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YLhgqHa6CZtl6HEi40OTHdN5NFt16czUoXkd5+y35sA=;
        b=KiwGVrv25fP/6+0EspwmVNDz0KqrA7uPhfUz+V7Py2fXlqqcbHD5JWLCdpE+NoUPrg
         H/3drAx/2ZMFajEiwAnKG9zMIdM1WA5unOyM9lhfS1yVb4UZktlJTlZZ3f4CBZtPB5rx
         qQHE3FEriOG9UHJNLFb6GHHhl5WPHqcBdRacWXYdmGLF48eiWiu/uz8CnYEfoqMw+PdE
         EdEzPtqMVP/Vxshf43o+4GqlfVO9gk6KhnkwIyhSGTg8afwjgrSGkl8aggCLzN230crj
         Qv+umAwWMDPjvmW7bnzii/M3N7uRVzFmRS8l10X7VoDOEJlAwl0xSeZz1RSiPQB9CUVE
         qA3A==
X-Forwarded-Encrypted: i=1; AL+hErFyZmfz+00nvn+QuMcYJPrk9CFidC1azTOvdV5McF52t4C6vYtJKgbNB+bIhfgpUaxGXLARw9tmJ6efe9w=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHSZ/kY+owlMcsbclIzN4qUoHLcSmoxNPGkwasyDjkbLjuAKKhx
	fJAwNOxkr1EOy0966w/l9UxMVJTRaHOkFHylzVlxMAq8LJPYAgRHdbY4zJbWKs4Sa0g=
X-Gm-Gg: AZFdTZdVo7TeYmKyJ51VUqP3qGZqMRRq8kDBSiUPRveGLwSF52FyiOb5+NGgJlAn7Ad
	CvCX8RaQ9aJ7Pav2huMTB2/Akzfu2933C5rYtBN2keDFlSSFzqdTCCORFk/Q1fdNA3kCFcVSp9J
	0vto0NOYXzxQGjO3hUpgLpLlArXgv8WJAi6eHH7atNOqM3MKua9BQXU2gaiO+cNL53ld0okwrGc
	vLVEvH80fG3yyQfFwPrrT1EIgm4AEBs0xRcmJAv2uqE5KbPLPWSAk4dPWP+M8ilL13y3K8D/rdQ
	X2YMLtWOkdAsS92dD45OSNR60UT6ijTNxTGnBUeJouhGoVGpHcaKYoCKdNVV9vDya8mnlMRrWV5
	rvUbO+VEiLzuGiG2wPxtwnOAE7yFuVNjRB2bFtfrmx0xnaRHRO+do1dJf89KBWee7m6tqYWLC38
	n3HLY1hLk+cAOVKc808wOPj8cgSOiJBODfrVocJcHsQ/JhJduvbFlhVkwXK9UyM5JQqfQfaB1Ll
	bvP3sx5bgsSmp1bKlup/FVoxzUEBGGGbKupMt5qlCidX7lMP+jy3PzD+/Tt4gam0X/15DwxPP0g
	suEvqMgPY1n9WMOC1NCQciHTfIhDHE8StFpxGM0tZ5wNFCRqmQUvAJaQpCFCp1EpPEHOCaJizse
	egr/XsDf0VVPeiHfEL8fRvIt7X28=
X-Received: by 2002:ac8:5dc7:0:b0:560:48fb:8c8 with SMTP id d75a77b69052e-5605084a67cmr12977431cf.1.1797497188256;
        Thu, 17 Dec 2026 00:46:28 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e08703asm39810261cf.5.2026.12.17.00.46.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:46:27 -0800 (PST)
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
Subject: Re: [PATCH 25/28] mm/pagewalk: only walk PTE tables we observed
 without a VMA
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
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
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <179748815160.2329398.14679420506482638529.b4-reply@b4>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-25-294d43c772ab@kernel.org>
 <179748815160.2329398.14679420506482638529.b4-reply@b4>
Date: Thu, 17 Dec 2026 03:46:26 -0500
Message-Id: <179749718675.2329398.13515338342003952986.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-17 01:15 -0500, Gregory Price (Meta) wrote:
> On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> > Without a VMA, walk_pmd_range() reads the PMD multiple times to check
> > whether it points to a page table, and walk_pte_range() then reads it
> > again to walk that page table.
> > 
> > However, ptdump only excludes page table freeing, not vmalloc clearing a
> > huge PMD and installing a new one. So the PMD can turn from none into a
> > huge mapping in between, and we walk the huge mapping, such as an
> > ioremap'ed PCI BAR, as a PTE table.
> > 
> > Let's fix it by reading the PMD only once when walking kernel page
> > tables, and retrying if it does not point to a page table, like
> > pte_offset_map() does.
> > 
> > This has low urgency, as it requires ptdump racing with vunmap and vmap
> > of huge mappings. No need to CC stable.
> > 
> > Fixes: 488ae6a2b933 ("mm: pagewalk: allow walking without vma")
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> 

with some nudging, got this one tested as well.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

