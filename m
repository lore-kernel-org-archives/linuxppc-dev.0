Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291A4606A336
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 11:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=FZYh3eTc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqpDQ3qdvz3bjG;
	Thu, 17 Dec 2026 22:17:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.30.118
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797498811;
	cv=none; b=ZGx0LLOCQ/KUPWdjxovSBpy6PzTnCJXGVaz7uYjk/ZgDSIfh0XQ2pfn/Zm1P6Z/h7Gi90F4dsh+uEWws5aKXyCQDnOHGeRYymYv5kbpWaeQ96aGpKESkiP8yi1+0ib0UXG9zbi0XrkKvfUshI1LrG/bSl/hLJRgFSDRH3gjLz+x3w68a5laxr5dl1RcWVUnpgBPOxxgXJGtKokAO1Lb0luEv7mh1o/NpEMsBubojSWrjvLXokYrhjNcFphVAUX/KPd1BYSWoXDST+hhAhSVg2ZmWogj+elFEUJvS9oX+xyhaGVLXZeQldDt/3G9RWUdq2GZm4cd/WgLa5DtRkYINIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797498811; c=relaxed/relaxed;
	bh=npDgGfoCRD7v1jThRA30oAr9yoMae2uSmiJsJiMgfhw=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=PFw1xcWQrF7gLONqB5KZG5X80VQwO7FU1FDZpqmsuzmUHFkl7CwI/SxHjm1bMS9G2W0wpI4LJDaKDNRyJ3gr1mbV0cA7kTIxXVTxDoeR8rSs67URIeubQM+vq+y+MlMEzdbqHRA91VOk3yVOXsKBq12rlyBlWuz8aQk9oNt0s+3TeODAq8duzrRoKKylShGMZEQPbzS9i9Uj7k52NaA+FqBC5SXjP/mUGU41DkEDtTfvQ1m5dxEgbgOyY9eYOuaCPpRM2HiNuBXvws1vESsUlz8n7Tgh2hFcmNWK6UbtMStz96ElJlhg4pS7tHqo3y87yax4EmhXvM1S9FGHYQFSTg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com; dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=FZYh3eTc; dkim-atps=neutral; spf=pass (client-ip=115.124.30.118; helo=out30-118.freemail.mail.aliyun.com; envelope-from=fengwei_yin@linux.alibaba.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.alibaba.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=FZYh3eTc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.alibaba.com (client-ip=115.124.30.118; helo=out30-118.freemail.mail.aliyun.com; envelope-from=fengwei_yin@linux.alibaba.com; receiver=lists.ozlabs.org)
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqlSn0zvWz3bZs
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 20:13:27 +1100 (AEDT)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797498798; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=npDgGfoCRD7v1jThRA30oAr9yoMae2uSmiJsJiMgfhw=;
	b=FZYh3eTcilz/gByuyRNje0Rf+qubcKKZeMCsOXh9qTUPJyx6RfNRgCRRU8kOcBhmyqQ9fWO/+Dbg1NOLlXirWL+GCNaNuXb2vk8TM10lS5U11jn9RfFUhQK0fjaubc6W+qsLH6AnGWzIQbq6kZ/o1IF3Cm2cDzhZo/Ob2DfRcmE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R691e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=fengwei_yin@linux.alibaba.com;NM=1;PH=DS;RN=87;SR=0;TI=SMTPD_---0XHbE8LX_1797498788;
Received: from U-V2QX163P-2032.local(mailfrom:fengwei_yin@linux.alibaba.com fp:SMTPD_---0XHbE8LX_1797498788 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 17:13:11 +0800
Date: Thu, 17 Dec 2026 17:13:07 +0800
From: YinFengwei <fengwei_yin@linux.alibaba.com>
To: Zi Yan <ziy@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Hugh Dickins <hughd@google.com>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Barry Song <baohua@kernel.org>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>,
	Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>,
	Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
	Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>,
	Matthew Brost <matthew.brost@intel.com>,
	Nico Pache <nico.pache@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
	Rakie Kim <rakie.kim@sk.com>, Rik van Riel <riel@surriel.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Usama Arif <usama.arif@linux.dev>,
	Ying Huang <ying.huang@linux.alibaba.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, kexec@lists.infradead.org,
	dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
	linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org,
	linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	nvdimm@lists.linux.dev, linux-mips@vger.kernel.org,
	linux-sh@vger.kernel.org, linux-doc@vger.kernel.org,
	Phillip Lougher <phillip@squashfs.org.uk>,
	Pratyush Yadav <pratyush@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
	David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Felix Kuehling <Felix.Kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Dan Williams <djbw@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Yoshinori Sato <ysato@users.sourceforge.jp>,
	Rich Felker <dalias@libc.org>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Lyude Paul <lyude.paul@maintainer.cc>
Subject: Re: [PATCH for 7.6 00/26] Use PG_folio to identify rmappable folios
 and their pages
Message-ID: <ayOno1uFQGmStsxV@U-V2QX163P-2032.local>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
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
In-Reply-To: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Wed, Dec 16, 2026 at 03:02:51PM -0500, Zi Yan wrote:
> This series uses the PG_folio page flag (reserved by commit b26c65bedbff4
> "mm/page-flags: remove PG_private") to identify pages belonging to
> non-hugetlb rmappable folios, and stops calling into rmap for user-mapped
> non-folio pages (e.g., driver buffers mapped via vm_insert*(),
> remap_vmalloc_range*(), or driver ->fault(), and vDSO).

For pages inserted via vm_insert_page(), memory_failure() can locate the mapping
task through rmap. Why are these pages being filtered out here? Thanks.

Regards
Yin, Fengwei


