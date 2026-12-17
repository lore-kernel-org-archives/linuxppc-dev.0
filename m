Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F01B8606A32C
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 04:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=IL3AE5Zj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqdkh50dlz3bf2;
	Thu, 17 Dec 2026 15:55:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::72a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797483308;
	cv=none; b=Lpos7N7QQ7QEcusn2jIv7dzqTo3Kt+BmPJWPF1QzQpqRAYrjkXu6ChZeDsItJwD1g3uuSJrR0gwDzRk/FfE7kjwR3aK9bigCwBNSQyO3bFnlzWuP/3etTWzJhIcZvUcAtDD3jbUzjHZ0RWn6DFRqL+5NjPRZZz+wQyzT2V1J14E92SKT0bWnlAmjCXNe7dZzmQNdzQ9q9Va0LBYA79mHWWamOsRXXVyGXT1VOP6QGOXLc24bNP1t1lAaE6fyJU/uG4orAqvSlgfi9gB1F9cg1tsz2PjLbjSUKMPzIIXUVHypIAQcGpGw8llRNKIc4KUoQJpuRFWmWAANgcBO5QhZ2g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797483308; c=relaxed/relaxed;
	bh=0TsCdJdrQvHionUJl5Hq1OMpaVY8/CRUo5edZR5nOJg=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=FykgcwgVZb4wjPs4CuqAxsrmQbngenU7Pu30CPj9laDlBJt8O007WaWbOZgR8RJBCowr1AbWTNdjyIVggvEQsJ/45v3EQCyklvmiJCk+5pgGfTiKHOudyQiBVGJdNNwlu7HDo4R4Zkp9pCfzUbtBmIH/39hxz1tbZOvwJZbdFBWAavo9S5PFp6BJMhXfUSFzzkOySFi6nSAFPZf+IKji3OhtbB2u0GoNfGlZW7znhkSkNSG/mVh2dBHqlsIK4RVuiOn0X/Z0JyvydCiiDiWhb31SPKSWhzwtsUe4xFSWd7XhBIWJPDVFO8U6fcpmXleDQXdN3qtLK3DfDFxfi+sA+Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net; dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=IL3AE5Zj; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::72a; helo=mail-qk1-x72a.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org) smtp.mailfrom=gourry.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=IL3AE5Zj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gourry.net (client-ip=2607:f8b0:4864:20::72a; helo=mail-qk1-x72a.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org)
Received: from mail-qk1-x72a.google.com (mail-qk1-x72a.google.com [IPv6:2607:f8b0:4864:20::72a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqdkg6nMcz30Vv
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 15:55:07 +1100 (AEDT)
Received: by mail-qk1-x72a.google.com with SMTP id af79cd13be357-94965745d92so41860985a.2
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 20:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797483305; x=1798088105; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0TsCdJdrQvHionUJl5Hq1OMpaVY8/CRUo5edZR5nOJg=;
        b=IL3AE5ZjnLOSUxTLf8IBadHVRnzhGRQLHslfLQ9H2r9QtTmu/JcYHqqozHILq/TQmP
         obyn8wd/ZuclgHAp+uzAOARznmEibF8dGhXMPA4SF1YqBw1vT3Szm2T7n68nmHhP5tnf
         1sO5N+XdezpUlxeBSAaRRckqIuqmWQa/XmL5LmZmMRPkHDQS34kWCIVWBCX0KXfMOL7+
         RpJ7v37SCHzEJoIaXWSKOOzNADOy1Q7fOjuyOnd8a2YBtbvJZtGz3LDecSUHLIIi6rhA
         r5w60WJTV62Zeloa/vwc1BdP5UrflvxHF3A45+6Zy313uBsEk5msax+sY8+Klmr8ATyT
         FxzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483305; x=1798088105;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0TsCdJdrQvHionUJl5Hq1OMpaVY8/CRUo5edZR5nOJg=;
        b=KZCKMVYFbsQUHEe8zf7lXTnE7jK7duDIgHyc56WD/mq3VgG3NH7HhucTZUiUfd+3rV
         mxPI0RbpPq81jYET03ONqAMQdQC5mTmI5DJSEGQFrMvDhfUM9aTPgxZsb9U1NaABJAV1
         cVGVUTngL5OPShp9jkYy6zoo59m6t1KJsYRJURhW9lljCAfucauxAKWL8I6v/1WZW5/W
         6CAdEdg6rKM0+FD875ZGPJaC1MnOJEjyI0kN3jNYQAopWTaYKx7fcqfjh3RYiqLs2izk
         kDws1RqgiQR/3qoqwGKbi/2M1q67/wxar6hyu/PVJOXfb8/qrYjpaSwYrHP13kmhoe4z
         iY2g==
X-Forwarded-Encrypted: i=1; AL+hErEiHCCyl1vCuSo73NSYqe9ul6xB7N0Xodhi5LdKSaZD914HT121QFn6c79HswHPKABdE4AoQZZfL47bJDI=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFOWoqMJk0hS/4jKjvI2TCEenWFPm2NFWV07nvOwDqil/66ny3G
	DLRUbH6Wr7UGcAlSYgoSPDuaYlofC+1tuX/yLOv15R0/PnLNH4ZETTM6M4dl3L3tNJ0=
X-Gm-Gg: AZFdTZfuyJB8AngUOLLef5TUfZSgCYJMs/fgGvadWquntwclHUH0zZD5Nwoi7xk7//W
	n1YjbWOggcFdTRyd9670htRwqWgT8fdH1+a3iTPMX7KyeXRw8IgGlKhYZTTUWMN7QLMi+2CSth3
	ahiVKYLv7Be2IOxRdC1aD+WoGgDRtSipVTE6UM+/W0jHkXgnBiemL6lizCUPrupc2RoHqEiM5Pj
	xUnjfTnQGvIQagPdyEFsh7tz6v8OSBEZghWO9WqeMDsfccpgH9nariMe7uYe16YeTC9SlBiIBst
	zEpbgrVimlOQL3nK+Pt6xImY7mW20cWMoX0ieHtFHKiVw3at2pPRlHSjNkSb/6EIh1iLghgR8MO
	jNMJ+YI3MT6fzPycmXIWijfwcl0cyJ58vza5W+yxYKX3N5aJgmzKlTCDWSUnQsj4nw9tiDHiyFb
	0/b9RdYvCmArYVMU4PbM+IIIXi9Gokcj4jUMM0nJHVeHc2mE37iJi0uXANkkgLqGA5DQ97v9n3Y
	YYmjptyDqvReNM/Pjmseh1nsz3bn/wXJJlDrAYauDw5T8v8CfHE3yUrB1SJsJfCDo3NgFpuS0Hv
	4h6SUUeMLLyEXxJ1V8cP1x0WsXMX4FFebAyOU6J0FrR9SXFLnPuKCn0+VAMF97llAl/scFm5W2U
	JG/mZ7F5CsUOkbBqEiRXPk6q3nw9kun3oPRGSo0hZOXgbcXpc
X-Received: by 2002:a05:620a:288d:b0:94c:9063:a9ed with SMTP id af79cd13be357-94f0b74d5acmr111958985a.0.1797483305294;
        Wed, 16 Dec 2026 20:55:05 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9244fc4d319sm10399336d6.37.2026.12.16.20.55.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:55:04 -0800 (PST)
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
Subject: Re: [PATCH 02/28] mm/migrate_device: split PMD migration entries
 of all processes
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261216-fixes_core_4-v1-2-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-2-294d43c772ab@kernel.org>
Date: Wed, 16 Dec 2026 23:55:03 -0500
Message-Id: <179748330376.2329398.4656512806978071581.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> Ordinary folio migration allocates the destination before unmapping
> the folio, which installs migration entries. If it fails allocating a THP,
> it splits the source folio while it is still mapped, and only afterwards
> unmaps the source folio.
> 
> Device migration, however, installs the migration entries first, and
> the driver allocates the destination pages afterwards. If the driver
> falls back to small folios, migrate_vma_split_unmapped_folio() splits the
> folio and the single PMD, but leaves PMD migration entries in other
> mappings in place.
> 
> If the THP is shared with other processes, for example, after fork(),
> remove_migration_ptes() then finds PMD migration entries with a folio
> that is not pmd-mappable, triggering the VM_BUG_ON_FOLIO() in
> remove_migration_pte(), and installing a PMD that maps a small folio.
> 
> Let's fix it by splitting the PMD migration entries of all processes
> through an rmap walk.
> 
> Reproduced with test_hmm by migrating a THP shared with a child process to
> device memory with HMM_DMIRROR_FLAG_FAIL_ALLOC set:
> 
>   kernel BUG at mm/migrate.c:377!
> 
> This has medium urgency, as it requires migrating a THP shared with a
> child to device memory and failing to allocate a destination THP.
> 
> Fixes: 4265d67e405a ("mm/migrate_device: add THP splitting during migration")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced and fix validated

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

