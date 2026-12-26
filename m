Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB26606A31F
	for <linuxppc-dev@archiver.kernel.org>; Sat, 26 Dec 2026 18:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ClwezZRt
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jxW4G6BlSz2y7p;
	Sun, 27 Dec 2026 05:15:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::f33"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798308942;
	cv=none; b=ovyqgKaOqbaqqvkuBlAQ6f/14RUYUBYwPBXbKjqNWgyiUL3cz/aV2s9PLMd3QMmAb6lCSLmuzvhqnsGxAm/S0T+vv5w2KN1iv+DxN917G6jG6A2bmgEDfgH4/x6Q52m5Sla2u0hYAKKojBvdZNe6CCJpZrY4dBVx1teTghL8zjVv8Fsr5nDLCA31knbuSNW37JOK67TxDBRSuk9PRz1RApgT1/0XEsFVxPq2vyh3FZwQEnQgQWf4BjQSXq/YyQPBDpfOzZks0S057deuFktVMNX6LU5f6ek4wP7K09LrLggv5MWMl8QjHKgXtStP7hXXyRoaA3N/vlv/E0C8FDeReA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798308942; c=relaxed/relaxed;
	bh=cx30eMupBbRR9qK7ZYurWJY2MMk+58USsxy+yI8ab18=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=V6D2mzTewOsFlLpFNHxMO6S2ukEReIRVJmAXOwJABNV/jfKuke+RPoA0RwBmR5x4GzFEPLBOCjbG/QqPhZYNmvjdWe20ZiSuFyVv1buM/1nC04pJt4NNyXtkXQQ1etR9ZHg9chMkQQYAviPhb7DdUIJ8RTMxoAYPqpxrZPVc703bwJlfRv1RHbubop4sl0PQj30w9vVZcqHf+nNfONNLx6VphRr0ksiSNhGt6k9cKmFrAZtt8PW9iDIKm/1rmEMVwHPgn334+8naQa9b1qv3z3qpNBsFN0KkQPKBYvc/FTsJVwrbV5dNW7+boW8xP28WxuraxCl7mJFGrAIRVCszmw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net; dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ClwezZRt; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::f33; helo=mail-qv1-xf33.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org) smtp.mailfrom=gourry.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ClwezZRt;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gourry.net (client-ip=2607:f8b0:4864:20::f33; helo=mail-qv1-xf33.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org)
Received: from mail-qv1-xf33.google.com (mail-qv1-xf33.google.com [IPv6:2607:f8b0:4864:20::f33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jxW4F06xYz2xxr
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 27 Dec 2026 05:15:40 +1100 (AEDT)
Received: by mail-qv1-xf33.google.com with SMTP id 6a1803df08f44-9248f394562so47137676d6.1
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 26 Dec 2026 10:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1798308936; x=1798913736; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cx30eMupBbRR9qK7ZYurWJY2MMk+58USsxy+yI8ab18=;
        b=ClwezZRtcn4gG9nyz55bJk7hEUB8CTirkf/mqW5UDdXxqWdMSCSK01XoLUdqCrt3Ae
         aA336xn6HGJ9paFRZ4oEU8P5z6cpuxUEUD3PtkxlKvFnNQL8KakmQVws6u6Yii7KoX9N
         UK7R82emUG5ZEnMwAQpDf+Mqe5oFdA9F6ZBlUErSOtb58ZMqZZ4upkUec5Hr7niMaNKh
         TnCmgzczWphrosifP4uhykO1+OV6YKXdqNn7dCq+D3CVuwKAGjdSqSkOquXwykn3+Ph+
         l5ymwyF4tYAzieunX9VhbiGnI5i9/2u/pyYdGo5IBbYEEFZAENA2SBMBg85K5ETS943I
         dwTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798308936; x=1798913736;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cx30eMupBbRR9qK7ZYurWJY2MMk+58USsxy+yI8ab18=;
        b=Fwi9IFXAGy7yU2tpaBQDI4RouPIHDyx95ZxXAYNoOOLvaiTfJGtT4yg5dVIJxHLwnK
         cNwnxkj8p/tiYYCu0ZwDKlDIr8v+VgRrKWm4UlyO90XYbhjHDENOMLdJKBpw9Zp64JFE
         pwFk1BWb5+bcrvj7nSicZ/mpJfXUxv9qPSEdi3ktZGLRndODdHNK6iULE49+nvyFlXsv
         PmfvNOQpEb0H4hcLudhLYF5KnrsgyzD9Uf3yEumL79pwSXdQC9Wv4hObtqDhwMlm+jD6
         6iPC9ON/OoS/vUhGFbASNNfrZAK4Pf18mmuiaL2uKLQMJ+clDqAQ0n2UZoKAAaY7TUQ6
         0ZkQ==
X-Forwarded-Encrypted: i=1; AL+hErFhfxLTKnWe1zIC+BWyGS56JU9smvn6T9qfDgtLa9l9WyMawaQcS0ESvZ3rdd+lS1AcBPmxpsHBiTTXsFk=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFkhDXxdWab83Qub+KjCO7Gcev4oyKbzmNl4kuVW17/p0DWK2Fm
	Odci/6wA4hR/U2VAviXDh4yRxV1TeqdM6FD460Vl7CITAG/neVG5DRKJYPUS1x4RbBM=
X-Gm-Gg: AZFdTZd/vWsVTEzwMpKwFLuxhIUGVgyqyxQUMG6iirZfxpsPJy/IvzPHm7zMPjAxzny
	3I65RDXhgMHmi62bzu6sfop+xoFQ9TdbLPmBd6RTQcJhZjkAwefxFHQsRzfBhay1eZXei8Xhgyf
	S0BDExDNL2Sxo44nbNwzgNFzotOQ2p3b+7Oev3lbRiwVeUAp9KSeEL+WT2IQpcr1cDVayRiWuBp
	LrZLGZAPZVv/joMnBUm7VOuiApUz6pm2DQSC5aiB6/6FPZC0lHGNuqKf+mop8n3tvA1jj/EbzaX
	aFrO3MyciZ/DBjjf89154RJMS1HSwsja3QXZ2zdW/xmXb5P5g+28QlrZ2LcllDesH61NOEu7oH5
	fQiB5vf3DPIaKl8KhwysPsqRbLw9yt2CmiCX4mzgPSFBTaDpyw+DYp7bNLNBoDEXXGYTC5tlv9g
	o/u+MG/0KCBl+Ebd6UWDScKxwUwExEYq2M2ahf8xuIKFnxPdOinWdgaEpY/S1srR9/6cXOrEdWC
	6OWxYHxPOMmJK5BaKliFXVI1mkGsC9ekoXMmaXCJffyh9JUE+gEakeGz1f39CPQHgFi5DhnRvOe
	bVH3K/FO3I7lpNzQTqCs0NmsC5vSUdOAJmXyPB8bhymKxXJskyd/snyaf08A1wwaC3IjIiEYAwt
	jH1jvOOdWEHwh6NhfTBHcxnQMIlM=
X-Received: by 2002:a05:6214:1313:b0:924:2a70:67ee with SMTP id 6a1803df08f44-9249fba24acmr283406506d6.4.1798308935883;
        Sat, 26 Dec 2026 10:15:35 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247821802fsm182859896d6.9.2026.12.26.10.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:15:35 -0800 (PST)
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
Subject: Re: [PATCH 00/28] mm: various (non-urgent) fixes, part 4
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Balbir Singh <balbirs@nvidia.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261218231526.5459155a94b128dded4e8c41@linux-foundation.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216230418.a0b8c6d572679fdecfea72ef@linux-foundation.org>
 <62134689-4849-4757-92cc-0aa7956988f5@nvidia.com>
 <20261217140256.cb28653c1a4c99cea3d8c4d6@linux-foundation.org>
 <033ee89b-1074-4624-8846-062c53cc3b79@nvidia.com>
 <20261218231526.5459155a94b128dded4e8c41@linux-foundation.org>
Date: Sat, 26 Dec 2026 13:15:34 -0500
Message-Id: <179830893406.3888756.13679870711263894236.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-18 23:15 -0800, Andrew Morton wrote:
> On Fri, 18 Dec 2026 09:15:10 +1100 Balbir Singh <balbirs@nvidia.com> wrote:
> 
> > On 12/18/26 9:02 AM, Andrew Morton wrote:
> > > On Fri, 18 Dec 2026 08:54:29 +1100 Balbir Singh <balbirs@nvidia.com> wrote:
> > > 
> > >>> Performance: no change beyond noise (within about 3%) in 24 of the 25
> > >>> measurements.  GUP-fast over a packet ring, whose folios have no
> > >>> mapping and so hit the check added by [11/28], took about 405 us per
> > >>> 512 pages with the series against 190 or 370 us without (bimodal
> > >>> without it, cause unknown).
> > > 
> > > This slowdown was bogus btw.  CPU frequency changes messed with the test.
> > > 
> > >>
> > >> Andrew,
> > >>
> > >> Thanks! I am wondering if it is worth converting any of your lib/test_hmm
> > >> changes and other tests into a permanent fixture, do we need a new security test
> > >> suite for mm or should we get a new updated skill?
> > > 
> > > Sorry, I'm just not understanding what you're proposing here :(
> > 
> > Just trying to see what it would take to reproduce your results and it can be
> > automated via an AI skill? I assume that the test bot wrote new tests to check
> > for security issues?
> 
> Ah.
> 
> There aren't fixed security tests as such.  All the testing is planned
> on the fly on a per-patchset basis according to a broad set of rules
> I've given it.
> 
> For each patch it reads the diff, the code around it and the list
> discussion, then writes its own tests: reproduce the claimed bug on the
> unpatched kernel, adversarial tests on the patched one, find race
> windows in the source and widen them with delays, inject faults into
> every changed error path, and A/B performance runs.  The security
> problems fall out of that.
> 

fwiw re: race conditions

I would explicitly say to use kprobes where reasonable to hold windows
open until you the trigger condition is met.  This makes 99% of race
condition patches I've been testing deterministic.

It's basically as-if a VM were hit by an IPI at an inopportune time
to cause a VM-exit.

This will save you an extraordinary amount of cycles and tokens.

This kind of technique / skill is not particularly useful for
bug-hunting because it requires you to already know where to inject
the race and how to trigger it - but it's great for validations.

-- 
Gregory Price (Meta) <gourry@gourry.net>

