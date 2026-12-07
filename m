Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A013C606A336
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 15:36:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jYeQ0pYc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjmRf6zYYz2yMn;
	Tue, 08 Dec 2026 02:36:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796657806;
	cv=none; b=XEY5BOH2kOdGxT7Mbi3joCXPTOROXsdxBYXbHedB7gX4OCTNs5f3jD6AxY4mLF/86PfuAdYymxYTtvJEMvjXZN16toDKpN7Mf5tac2dMZpS82XGqzCU62eAFHrWvVNScFSjWRajWCdTzrjomQzvnTSfZQmV2gnJIkJUQGAgeVZOTR5SrkmzBZ4m9UJRh3Zm7+yPc8thivm8H7/PztRBJZYpsvGXRPGga2oKMlvtgf4IF6OV0PscXBmL+goF4TUKX/TwLH+xzRxLiU3gmZt3048BTyTTkSTI1+gz65W/JCEaIl5uG4twGn+02chSP/9+4oB7l951OeQJzNxA0GFX1IQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796657806; c=relaxed/relaxed;
	bh=zPr7T0qpz59lGSckzsoJuGtkdvOnNeNzbvC2YQ2l2ys=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References:
	 MIME-Version:Content-Type; b=XnKWocoohx+28GzraJZVzhDhc7KJcGBj4yXbY3IbBHz1gkh5nV5gL4jcrlOM8Vl6Hh5vH4z8p4c1iTj77mIKVj0zE1QMcrAmPU2Egd7bzchSnrTugWViBuijfZrSXwTRbG80hXGTExdUIYPVuSYswHww4Tlh2dFUfnsXKBfAfRDnFIvuXTGxxLQ76uXH4dJrB9YEsQpUMnYcyyqJAp3uX5GdYhRbswU0eZ7ubqeL1baLQKRGU8LgS02yWsN6hpCsltfQAKmD/fZomTU19wZqMhWurFyocxoRhbqZYdsb22fP+5oAuzSLMqp5KWiaET2Vw0MaO6MwR2v8+sFN5MEMqQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jYeQ0pYc; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::132b; helo=mail-dy1-x132b.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jYeQ0pYc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::132b; helo=mail-dy1-x132b.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132b.google.com (mail-dy1-x132b.google.com [IPv6:2607:f8b0:4864:20::132b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjmRf008Yz2y2T
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 02:36:45 +1100 (AEDT)
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-387486ad5abso6047265eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 07:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657802; x=1797262602; darn=lists.ozlabs.org;
        h=content-type:mime-version:references:message-id:date:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zPr7T0qpz59lGSckzsoJuGtkdvOnNeNzbvC2YQ2l2ys=;
        b=jYeQ0pYcuABTcVssM8l9+SIg9hqz8JkewykIP+V5zpyPIBuEUe+B5rOyQeevFVVhO1
         +bHmc3gbILsZkz64nNnj8MTV92uqgisEQgmL0zcHHfRwqotHIyXcn8qKqfO+nVs+GyB7
         Mc6/dlKjYyGPr0g8e8JAQi4LixR1L7l4qtuXj1vNwDPEsrJNIaqXsoehjE3sbBadqWnx
         V9Nz+bdSQUUyvMsA/Ga4LIGpLCYWd7E8MlEug19xWlC+o3uGiqltB9yHLLgu6vCs3SVp
         UYHnZYsCp4MgbGtwdwRRKQ5N1aIy3QtIku1MjrbiMJHvDnbPwe65hcnOEVZLtPl4OIDb
         BWSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657802; x=1797262602;
        h=content-type:mime-version:references:message-id:date:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zPr7T0qpz59lGSckzsoJuGtkdvOnNeNzbvC2YQ2l2ys=;
        b=slopX5X78QSjJEutTztKvXeKB7dBjtOBaJ7TMZUsRdW70+snGwGjDmAvojtKLXPL9m
         Bn9H2TsUIow++opcEwazMnjcNV7EteySITsf6acaktqvPHsRrWlUNdn3wZk/NsDILOuw
         tIc/3nWXXO30i/bkjo6+BHOi6XWHqWHnQycEadH1/qdTGmA+Ihlqh1R/ycdMRXvd3s/B
         TzTOk1JuoEPrh8PTF29AXM1Rao0ORs3N0mT2qLLdL3K0Hata3I4VDqswBwvy7uc68Aap
         IrYHPnto2kpv5yHcucTxArxtMoYKJ5cl2KvlNlw1pRmxHf3/2XFx5cmui8yxX2/r1gj4
         sbXw==
X-Forwarded-Encrypted: i=1; AL+hErH1QqXqAhTk7lDgLNvhfEYrW71DIKO1n9Ka561fgxl/1yQkoI6xa4tXYJtNT4FL/l2JO2MoPzfgvVpE2OE=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEAt4A8rnLWykvq4ZcDNuFc+h0P/hx4A39cBCr3Wzl4l03UZFVA
	6DxSHSgInmASLxhW2CMJIHa75jnyOpK82rhuANrHPTgSZTQJqlXYJVMK2lqRK7nFFCg=
X-Gm-Gg: AZFdTZfzTwm8ZVVolEoIAeyrp9ONeaITq+/qi47b4fFhorrfyM5YqFzlBgPQqTg0XwI
	z9m7l0hjT9xFTxrGvrDZ7vkLNId55++wEScCzWnTocw+dZscMPqJW0Ej0C/fjXQv42oM4bA6gII
	PCgVm3Vm0qMLi1/7Km/zH6uatn7AK8fv3vpSpxL94VdnDMNK8KSL1Lc23uDGftBNHSEmTc0QfCN
	eo89SZP2jKyIg4n5I7EYyvY8Hh2rXbDg2vPl8rXs1y4pnHjofIR4hwm5dSrS263TyEE8EJA+2Wh
	7v4f95mV8fsECm2CYqVR9OcMnjfMgAC3Yeyv0VJHUMM5Hdy1o6wLSKE4wAxaYCDF4c39h+wru8Q
	iNv9Jjg8ZY0fYG4ssTBMA1uOMVjtj+YdqNgUGD0nr9db33k8gl7okaEsbCrAqhMyI8jeHpxBoC9
	iAPVnWCzB44K/x2k9tMFm4mLlsxCR4lVcneF8DVA0msWZjcNG40F3C+dWhDIHqbfnOz/z50BkS8
	T743j5ajs/e8YuTPOTmUgJqWq8d8d4B3ftPYnLpN10FBHL5q+RWXgID5iy7QMUcT1sNdsGIBT/9
	Vx2wpLor3mILWkeeFLtFHij797M=
X-Received: by 2002:a05:693c:62cf:b0:387:465a:8e77 with SMTP id 5a478bee46e88-3875218dc24mr10834863eec.16.1796657802232;
        Mon, 07 Dec 2026 07:36:42 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm71205748eec.18.2026.12.07.07.36.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:36:41 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Hongfu Li <lihongfu@kylinos.cn>, Jinmeng Zhou <jinmengzhou22@gmail.com>, 
	Mina Almasry <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Naoya Horiguchi <nao.horiguchi@gmail.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Mel Gorman <mgorman@suse.de>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>, 
	Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Guillaume Morin <guillaume@morinfr.org>, Yang Shi <shy828301@gmail.com>, 
	James Houghton <jthoughton@google.com>, Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Peter Xu <peterx@redhat.com>, Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
	Christian Brauner <brauner@kernel.org>, "Steven Rostedt (Google)" <rostedt@goodmis.org>, 
	Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>, 
	David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>, 
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>, Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>, Sashiko <sashiko-bot@kernel.org>, "David Hildenbrand (Arm)" <david@kernel.org>, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH v2 11/35] mm/hugetlb_cma: reset hugetlb_cma_size if the arch doesn't support it
In-Reply-To: <20261203-hugetlb_fixes_2-v2-11-9bbeabb555d2@kernel.org>
Date: Mon, 07 Dec 2026 20:53:27 +0530
Message-ID: <se09unbk.ritesh.list@gmail.com>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org> <20261203-hugetlb_fixes_2-v2-11-9bbeabb555d2@kernel.org>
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
Content-Type: text/plain
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


++linuxppc-dev
  ...will help if affected arch mailing lists are also put in cc please.

"David Hildenbrand (Arm)" <david@kernel.org> writes:

> With hugetlb_cma=, hugetlb_cma_reserve() reserves CMA areas for gigantic
> huge pages. If it ends up not reserving anything, it sets
> hugetlb_cma_size to 0, as it is the signal to the rest of hugetlb that
> the hugetlb CMA area exists.
>
> However, if the architecture does not support hugetlb CMA,
> hugetlb_cma_reserve() only warns and returns, but leaves
> hugetlb_cma_size as set by the command line.
>
> Consequently, we skip the boot-time allocation of gigantic huge pages,
> which matters on architectures where gigantic huge pages are allocated at
> boot, like powerpc with the hash MMU in an LPAR, where the firmware
> provides 16G pages. Further, we disable demotion of small huge pages and
> don't clear hugetlb_cma_only, so gigantic huge pages cannot be allocated
> at all.
>
> This only affects architectures with gigantic huge pages but without
> hugetlb CMA support, such as sparc64, sh, or powerpc with the hash MMU in
> an LPAR.
>
> The fix is trivial, so let's just reset hugetlb_cma_size like we do on
> the other paths that don't reserve anything.
>
> This has low urgency, as it requires passing hugetlb_cma= on one of these
> architectures. No need to CC stable.
>
> Fixes: dbda8feadfa4 ("mm/hugetlb: avoid hardcoding while checking if cma is enabled")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Thanks! That explaination make sense.
For Hash on LPAR the gigantic hugepages comes from firmware & DT.
So, if someone passes hugetlb_cma= there, then we should ensure that if
arch doesn't support it, we reset hugetlb_cma=0, otherwise the boot-time
allocations of gigantic hugepages on that platform gets skipped.

Feel free to add:
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>



