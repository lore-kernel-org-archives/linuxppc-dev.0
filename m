Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A63C4606A320
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 06:41:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=T+B4oHLO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqh572r74z30gC;
	Thu, 17 Dec 2026 17:41:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::82a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797489675;
	cv=none; b=LUfiZYVHHK8sVY3CQ/lzyxn03Z5yaLTwLq3fMM2tyHuIL8UZDeggzRzUgN7j9uMA4gMTdDbhMy/Xphc/UUEkGbN4LFikjwuMt0MIltYn9hC/km2OYyeu6fHFExKgylu1SOlJNJmPTb2qvksCqxvmU4Z1oeim1i5LPa4+jLoOZvWESpG3Yrbq4Ro/LbWXZ90sHCCRaVuxsJSL5z++NBKncYcra2eGz3OuGbUf2VYstUP+2VoXmyCY6+D36ym5oFhW8UUn4nrQUUs31ynlhk3e0sZuSoeio9fLohqwEvZzY9SmnhjN4DduuUQueV/Z7uvh8R7usH3zRHavU6v4PuyDBA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797489675; c=relaxed/relaxed;
	bh=EgGoOwQcjqS+jWSSOYIqz3wbsEJv2Uu89x/agHcNJJw=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=cxI+XZVEp6rapRvtG79dR6qmCQqM3vnW6Dq2nFKeNIaE9R5fQQ25TuKxnP+ycX/AGiDF4Rm+dVAunH2nIBceg62xUtTXQsrX6dtW0ZK6dk1oYUf+cdi556uE/TJFTPSNE/ZXMyPp3AU+6ag/+6+KJB+F9xx7NjhBawGmuxNLeLw6VPvr9S6Rp5gfbPPpH5Y4SGiRg0iBcc814tw948VKvSu7OGZwsW1k5+Yoxa2qouu4KdSLO+Rqi8+pAPgseZaFc8RN1F60XD0Xrk90slcP7hhad8hucoHssHAzWrvXr7XbzvvYmF3iafVNj4NyWOkzJzCFp3tCaHqTXj7jS0SXcQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net; dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=T+B4oHLO; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::82a; helo=mail-qt1-x82a.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org) smtp.mailfrom=gourry.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=T+B4oHLO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gourry.net (client-ip=2607:f8b0:4864:20::82a; helo=mail-qt1-x82a.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org)
Received: from mail-qt1-x82a.google.com (mail-qt1-x82a.google.com [IPv6:2607:f8b0:4864:20::82a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqh5620Hnz30WT
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 17:41:14 +1100 (AEDT)
Received: by mail-qt1-x82a.google.com with SMTP id d75a77b69052e-55f19d45cf4so5730711cf.0
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 22:41:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797489671; x=1798094471; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EgGoOwQcjqS+jWSSOYIqz3wbsEJv2Uu89x/agHcNJJw=;
        b=T+B4oHLOawKkseLd7ms2+VVHzzyjpIOM8f9JfsZWjkspHy24jaQXlUvILDInKZKnFE
         /UzOgLt7AO6o66xzMw7MNMKm1tnepq0c18/bWUVeREsHLL9VM8uV43kAh4++3EWFK/0n
         IsDfCMVF1HaVk6kzMvQwiPs72Atu5/epM6j5aWcwzuaprJg3J8CfyS78o0wwU6MzGc+G
         xVqSC/EU/iM2s2beoKtRwgYc69DiIo8J6JoWX++v5Wdi/d+hXmM4Qio1pHG6LUj/yLrA
         wrUSV2hMDhydAmYeVmvmBVmTIRjwdZu1+YZHmcgG/RMPfWzupX4tjzRzb08YFDsqpbIt
         YC1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489671; x=1798094471;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EgGoOwQcjqS+jWSSOYIqz3wbsEJv2Uu89x/agHcNJJw=;
        b=KubPAXFjy0BUAkG4EddoUR95WoWTgmvW1H9FuYztwhFbkR9dYcA8eKJNE58HtzAhGy
         a373FAxvBfs9Z88jCgfCWXnh0akbeCX4rkKsyBT2c6pXYFG/9OSS6z+Iyanyq5X4EWCP
         x7Nsg4mZqjn1xQtFWgyuFEK6lpEyYoEiAFLtPlgnYJWNIDujM6QRjCPbTYstT8OUeiEQ
         OLv2fcX6FcvPA4CMgaIe7l00LjF6tkancejx1BMPsQzhAAfQYP/5Jr/sdvnV/1I2YL4/
         yYzWMrylMB2sBs6t310j4STntxWBp9CWWnVy6cJNdx9xZKkTWWhHiGKKUfb/BT3rKsP3
         mktA==
X-Forwarded-Encrypted: i=1; AL+hErEGIYkZtWx9B1QGY56X+HOvBwDocndlUBkFHUMxnLr0sw+0aQ7HLEYs628v49cG6VI8mJ6s65zmvrp0Z74=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFaoImhCOPDlh9Ee9Cm5c6tatLuIsJs7fXjgbCTaUTKKdzDgn/E
	fxiBVFWK/xegbq3Y5UWBmIHlhQ9MRykhqyytQpRogGLFGq08uL1gzleArTTDJAb62NM=
X-Gm-Gg: AZFdTZdC1Dm1vUXF7a/UbJTR+WnjhNDyLUf1kbtYKUZ4bZNIUH4j89m0KIUPUaRYr0l
	alsE+dCscqqezmpivkTePSu06W8iFiDjcz8iBod1LbQOa48PUr5GIz7Lm0HLi8XTbCp97lzuu5L
	LYygfv4iUJR9ly/qC2lk17y4A9tAm99nXYHUDE5bL1dsY98AI6qF7seTE8nLMtCRfgbW65QX0BL
	YZ0lMmswUVetXcy4137BtLUySmtPiuT8X7dLKa/PNstWwTYe3a62DXu6RofHL82G0XRN22OcbZl
	Vs2Os5OE6WsDFA4tTUrhb+SPL2K9Mb8WnOC/e/jT3GKLGx8GkYMKIo9Hft9yrUnX32C/jSIfXSh
	8ti86CLVNEUFq81AC45DvPLl0ys3sQPlTNvxWvXml8wNgfUSuWDQRr/RZztwc8IR9xMyeqLbE70
	pp6lDqix9B1Bt0NLtWkxYjjMFXTNQtxght9MJSFMF3mP/IcCFxrHjhJceTBkB4j7I4ITkVRQeW1
	NOw7G5nvv9H1iPeaqU5E/uMz3aGP5FbFQA0KkvU3h0cJ7bKVlR5cTIKueho3eeOUcJhGGvxEHEy
	IqDBlzqxGDHEJzphESOZ7teBU1CMtesSkHi2Mmuebmq+Wqa7yLvvQXmlp3GbpF0Lx+3g/1v614V
	dJMV47W5pUJ9BZTT7Ih83MlDBv0g=
X-Received: by 2002:a05:622b:307:b0:560:44f0:a902 with SMTP id d75a77b69052e-56050ad2684mr8927321cf.60.1797489671500;
        Wed, 16 Dec 2026 22:41:11 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e4dsm37479981cf.19.2026.12.16.22.41.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:41:11 -0800 (PST)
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
Subject: Re: [PATCH 26/28] mm/mempolicy: make mmap_lock waits for write
 killable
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
In-Reply-To: <20261216-fixes_core_4-v1-26-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-26-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 01:41:09 -0500
Message-Id: <179748966985.2329398.7316982823145222031.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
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

was trying to figure out whether we could make this exit even more
cleanly because do_mbind() is already kind of a mess, but i think this
will do for now.  Not a big fan of `if (!err)` but it's good enough.

fwiw i was able to reproduce this pretty cleanly with
set_mempolicy_home_node and SIGKILL, but it's very narrow so yeah no
point in stable here.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Acked-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

