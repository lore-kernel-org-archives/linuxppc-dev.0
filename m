Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8054E606A329
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 08:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=BRE0DtiH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqkHC0bCqz3bbm;
	Thu, 17 Dec 2026 19:20:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::835"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797495607;
	cv=none; b=fGUZto6M4KJrBa9PEVkts95UPYMbWJOWX1S492C/rL480UZsTqRSEhImoQqty5MZVOFB8wSdXoxxpzOeLH5Rf+4QspLUJxTqnYw3/IW1A7Tuh6PfXwv8qZkRPwQgKxiraGCwsspNWOPRwj/Y+CILxMMTooIjfFQClArcyjqxw6XUXXyQU3MPTXVQT8K6mA1doejjIYHOiOYuyJt1xmwaDsJ/QVT0mcxRs2uX11E32g8L5gVETbkwqFg9KA/7JrCFvZef5lyBCSTof84qB9juoExe6j7YeewMCCMgvAHYmhpevZuPwSE9EmayBx1U2osCOYnCG92nMR93TnElkN4+MA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797495607; c=relaxed/relaxed;
	bh=u45Qdq03RX6fHt1Sa7+v5Tgeg/xiDJWf2JxP6QSewtE=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=kfAM9nkCOaZVfw3sZVJXu5V42xh3wXAXqXdRBlQK8BQSGJ+yoBgbk7Whgobe40O4D/Su3I3F4F3OJUxYRvjowMhT60+SPP5f4eOTLfSVzLrknhM178T/ak44t7bAfP2xwcHONAPQt7bJfiiO6LG86ARuZthVcotQ0MGUx0gk9Gwou8WJT6bGTWZGkLNBD01H6E7qdxr195UFnCTb7T3RsE6VmdERS1iaGkuPKKUtiZ2HcVHcpfzoljVABg8viflhkyR3wzGNDnchpHZCa0dNHi4TqKw5y38KLsMqeDhiFPq7MNsRZb0ClkMktbQCZ/qxKOOmcCG8QYwziv9vwd0Adg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net; dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=BRE0DtiH; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::835; helo=mail-qt1-x835.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org) smtp.mailfrom=gourry.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=BRE0DtiH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gourry.net (client-ip=2607:f8b0:4864:20::835; helo=mail-qt1-x835.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org)
Received: from mail-qt1-x835.google.com (mail-qt1-x835.google.com [IPv6:2607:f8b0:4864:20::835])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqkH94k1sz30W5
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 19:20:05 +1100 (AEDT)
Received: by mail-qt1-x835.google.com with SMTP id d75a77b69052e-55e6cf94434so5248901cf.3
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 00:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797495603; x=1798100403; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=u45Qdq03RX6fHt1Sa7+v5Tgeg/xiDJWf2JxP6QSewtE=;
        b=BRE0DtiHo2+KXH77xx8l29hu9JjvqQGsmdML2Iq/5JGjX/PnXExcuM2izEK0A0xtVF
         PKNFopQIKyqAHtNToIpubYAWIkII6cynzzjrdbfmiZur6Sza47aw/FEQxoIZLRZm3QkW
         EBMNXbJGLNfMuLKwqGyTR262BDcD9t2Qxik5guNueWcCLgt5/GLxgnHaQ06nszJ6rMXE
         V2Sv/nAXsGP/uLhGtadbW7EQzmaT4mgeseaIrXY5aGv+j2L2o7ieDZ7bre+O3kFtVOz+
         L4LeDkNO8oyWbi7JkGNg4PpJXdYH/StL9Hoj8mRBi9tL2wlWaOGs05ZzLAUC3wkZXh+G
         vSXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495603; x=1798100403;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u45Qdq03RX6fHt1Sa7+v5Tgeg/xiDJWf2JxP6QSewtE=;
        b=pew4Wpa3WAImKZHxCNoRecF6whre40BdKpc63B7bjzmrG1NSzoSOFJVpE+DH/UO56U
         z+7dexGqpLL7BGQCD6XdlVSxdQmOof+1fwtxFj9wapevtLP77SuVkysGvbTAwHheQ8Gt
         v0dt1P1NIxrnGa88nl+EWhv7cTCcbi6c5j6zpJcQd7jG995SL94emD94ww1rRrfZrfvu
         FX+MiuGfRy1zWn6YjXNAH7yUa7Qw1vcKYkXL91768MxfGMrbBVVLgrfM7a9WNwNs758H
         CyHTL650EKJvdEdH/Gxdsr4BxMgIbwM1EYHH4bK1TKuQLu4Cxfm4g7XqOthuwLlhHTxn
         nwfA==
X-Forwarded-Encrypted: i=1; AL+hErHvcpHV3k1bTtHM4xj1HiduTJvom0Ba7W3r32oemHRVLpeURfrg9tO6TfakpuzZjYs5CQT5x3ta9BLn6PM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEYGBJ3Je6efJerM2QP3VFpuHLkMdZDV2QR6h3kyJTQv1U2r4or
	M7Gx37QSmINaVwBLKYk10t4mWWJGECmIxf2L6CZEOCE40Enz1JxnivxR/m8LPZMiWjU=
X-Gm-Gg: AZFdTZet2I7uRjsYDjK4BZYml+5+JVzeDvWZu8TptYZecto7/D7Ne7RE7c2N/ughmFf
	ixgWY+ezubMFdK5phBy3dlQ3s3y/cnQNKon7wsqymtHPwQ4soa+9Pvh1xgyGg9w75qkJ8yAB4xo
	UmpKKXmp48dig+nfmALDbTDOLPvOyts8snviu5FW+BaElIamtgdq2ngWrsvWlMswPVE8EbFSJCC
	Rbv47AWvKYJLUldZ4Ke9/mWwSUgHSMu2+kJ8gfBT4ji79F0lWJsipL9ffDmuJfvFiKycmN8+Dp+
	rPblLg9GA+3AG4v6rC4GysmSnuYEou8zq0ZtmMqufUgUd0d/1JDKw4fOsGkp0SEnugauPF79E7s
	nRcX6T3xly3Ryo/DLOjEYFf9mPYHPNTzz2RkN7snlzVXNEJDfRxF+zvFNUQBMKvKTkXfQI8Ax/S
	KDgsdoUZ9TNSCRBjNzqVRotOU8FiIgW+ZvATe823ehCWwyTnC1TIl41zQ3ceMRpq60M2tEEGRKW
	iTaCBxjMPQE2bQR2Zq4cAwvElKGfrCj3nomCZAS54B6ZmwihWGv1Hj1DYq18pwtv3fOboOkcQ0L
	i99/eNY53pghqVOeB36k8HBMP9k9Zrn1iI6QIiW2T3kVTetWiAFLEyrPO36H2/nMSzG1Mg/SSta
	yWQgTrA9CaHM/4zMrYhqZyfiBN0IfvdsSBUJEg9s8o35oemPF
X-Received: by 2002:a05:622a:1a8f:b0:55d:2e70:a950 with SMTP id d75a77b69052e-56050ad3a3dmr14532391cf.45.1797495602776;
        Thu, 17 Dec 2026 00:20:02 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b01f9sm40095611cf.16.2026.12.17.00.20.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:20:02 -0800 (PST)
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
Subject: Re: [PATCH 04/28] mm/migrate_device: reject unaligned ranges in
 migrate_vma_setup()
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
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
In-Reply-To: <20261216-fixes_core_4-v1-4-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-4-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 03:20:01 -0500
Message-Id: <179749560111.2329398.988813997079993008.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> migrate_vma_setup() computes nr_pages from the unaligned start and end,
> but then rounds both down to page boundaries.
> 
> If "start" is not page aligned, the rounded range can cover one page more
> than "nr_pages", and things will start to go south when filling in the
> array, as we would write past the end of the caller's src and dst arrays.
> 
> All in-tree callers pass page-aligned ranges. Let's make sure nobody in
> the future stumbles into that by just rejecting unaligned ranges.
> 
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I don't know the stable rules for out-of-tree issues given this
is EXPORT_SYMBOL, but i'd assume any OOB write like this would
be stable fodder?  You know better than I do :P so -

reproduced and validated

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

