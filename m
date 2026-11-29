Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40853606A31C
	for <linuxppc-dev@archiver.kernel.org>; Sun, 29 Nov 2026 05:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=v2kLRWbf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jcb3t33lQz2y2T;
	Sun, 29 Nov 2026 16:16:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::112c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1795929402;
	cv=none; b=Gwq28K9fL5+DduDICm/cSBUggaTi8FVZkIjCwcIFkqPlAdqjX/lyR/Xme+UpzQvHnBOJ8mwwsJ8J6FnT7wwxUKYI6Kw78Wyqlni658BjMM02hOgATKhgrgUtq2Gdvpok4wz615wox8agErXb543/zMMOo46BJz4+mdlVU+DX0JX/dUOirn90WlcILD0mIUJ27l8fFI1zYRPGiqLm6zj6W2rWPgnSrp/8dXswVHUF0bqdGy/bbBUiOpYL7MoPqIS1NNzBLBmm+Oo533TS7b2OPFUFyFjLta7usNS5iF1j8vHcZrXLxt8DZgWFgh7SRL5U2ni8j1PgckqZyNloDQAqcg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1795929402; c=relaxed/relaxed;
	bh=L2DZT68uAihI9/8StpIcHM/fogAanbAqNF1vpefgI/I=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition; b=jX/+Nx001PAvZ73zqeb2JcTE0PEH7Yvr4f2rTPZRSZAMXLnfF0qXQ2BFsAx0O7EIFRdgrcElsBkXPAmgEBoIJIfobQwP9ibFAYBfiXAE3j9wCIMc3bfmAI1REdTy7yJx7hxEgedicmrUKIfR/SnRdo/JY4TGPgP16f422NmvtBt7DbP1A9NgAQOoLgyUq7r/ds1qsuWXQp9c3Pv1ueC1QCBRfRIScAX6JESYTX54avLyj6mCBgQIGYgs7Wrp2Yt6NmXJPzEI5foZGYPCBqRA7OCFQil0pgBk2+iwyiKU1Z4S0ygJUO3jU/XXLdtZmkTtsnOQmEmX9j7MEXqonm/vrg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name; dkim=pass (1024-bit key; unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=v2kLRWbf; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::112c; helo=mail-yw1-x112c.google.com; envelope-from=chris@chrisdown.name; receiver=lists.ozlabs.org) smtp.mailfrom=chrisdown.name
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=v2kLRWbf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=chrisdown.name (client-ip=2607:f8b0:4864:20::112c; helo=mail-yw1-x112c.google.com; envelope-from=chris@chrisdown.name; receiver=lists.ozlabs.org)
Received: from mail-yw1-x112c.google.com (mail-yw1-x112c.google.com [IPv6:2607:f8b0:4864:20::112c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jcb3r69rpz2xKx
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 29 Nov 2026 16:16:39 +1100 (AEDT)
Received: by mail-yw1-x112c.google.com with SMTP id 00721157ae682-8b51871c5c4so63859547b3.1
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 28 Nov 2026 21:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795929395; x=1796534195; darn=lists.ozlabs.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L2DZT68uAihI9/8StpIcHM/fogAanbAqNF1vpefgI/I=;
        b=v2kLRWbfqZ/TiBkY/ZM5pq+LCRuDwdG5OSRqLet0RhVHdixNJ4LNSBm/C2uPryoeaY
         y58RZMsuls2Dq2hq4F9lTRLIcMMbMLOiZ9HDf9tMPyhNfRd4MvrN/o+7obfSumgMtNT6
         TTDxesGXWyCJ8N/6xzDfPuVYVrmUDRHm4s2e8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929395; x=1796534195;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L2DZT68uAihI9/8StpIcHM/fogAanbAqNF1vpefgI/I=;
        b=roMvuO4Qgxamb8F9iKe8p597VkLj+qFcxuziflVt6Vv/XCj2wzV5a5RRidaVyrfv7g
         4VAI8uWXlm5pRE4RLpAHYeODvBMTdE7JQc40GvRnh2z7hbhwmm3+LVoCkjrha7wqjPPM
         +h0AWSTfjpy2Zcg5G9pe3vJvDSeNPw/7cMSeVsxTS7uYDGUmNIbe/IbaPwALhBBAZjKu
         iHwM3IvMxwK3VTwx+guUO4OjRDizkTJM89OlecEyySmEglGAuiWJjOphOCy7sFG/Z3lZ
         tKMDYol/jIsiCkq24AjcFBJlqj3BJBp0SzgvrdzRTyZG5jb8eXv1lsd0tkx9WPifdJuZ
         iENw==
X-Forwarded-Encrypted: i=1; AL+hErHcC9QW7j0XlaxQW2JuewZj+hCtfeG6ixvkK8GjrrcTQDtPdB4gtC/kl9Dl8RgSqiHqXQPIkZSi8d/ilEQ=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+Uhe8tswk1NLS9+ddfw8MgjqBItUm7xZjLddpK3sSmAhjEoj2v
	o+KcaZLQ4LrAVBxeegFZcwm4VDREW9YoXLFk5CeM5UZ2+rLNyA4ovodl96ay+FIl4vI=
X-Gm-Gg: AZFdTZc/EJKSIYckn9oHDcbFwV56UP8eH0XdKxJzEL9sN0TLpPhw7b4TmnGM4YMhOfS
	xl7NfZdyc9OeL4MhHnCpQqA68aQr21rJTCNOAViPJjK+80VrerMFAUPnAWb6TMJ3KA4fAiKKMwI
	H0/5WmFFUZpsTCFwwN/h19kZcJmUGzFkRCiyHaAqZxSw9AnIjNFndQpmePNRljEEsGQX0jafek2
	iIDVePrxC6gk5hTfJV8+oav2sxsLPQtmcf81ppkW56er6dQ8LpMLZVuzuMSMrTnD6UR0MR9XnG7
	7hCUZpG7BaJD+pN6/CZ9bGvORAj5XyEJrEL74HiumfCm5XC6h4LpvSGN0wuZPXEcBpC4HA5xxDr
	SaBa5WcAATHToZCEV17qHnwXZ/3piSvf0TIuZ5cvvE9Pg8Ufc80wGYSmBAwkkMtnibYCfAodevk
	UKrBl6UfyJuhCDCRUc2quxPNvlfbJYv0s/DQg2hGkF+yKHchjrkX/nevzrhMxt3acd5fmo0AnQv
	t1R4AAhix6Ct6vjL4LYYKMIliLAVSjlKUkQd1HU1ROTS3MCfVU0B0zYf649gCbvvPqVazDwPANz
	beZhuVOIhHCrRaA5YfIKqf4qo3wbm5JbxYf/bEj8PKEXQ+WxhYvVECr/5T98ASa1aMNFbUc5YHW
	UJFf6J/E9EMysgfXwPLKGJX311nIct0T9AZtGQYudEtSsFJ0GCQ58P1xSpzG0VuMd0hHH56xsDE
	JkB4pNF1cXRqxxnCSQj+Iu+8zBfTpou8y+5Es0cwgZkJQPbJjBT4a/eG3V/J7NakfQ8QpxKR9fH
	tD/6Z4uLKVs/w2KJUgd2Uw=
X-Received: by 2002:a05:690c:9986:b0:8b4:c8f1:666f with SMTP id 00721157ae682-8b52047a8a1mr106267807b3.17.1795929395170;
        Sat, 28 Nov 2026 21:16:35 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5203325adsm114089737b3.37.2026.11.28.21.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:16:33 -0800 (PST)
Date: Sat, 28 Nov 2026 21:16:29 -0800
From: Chris Down <chris@chrisdown.name>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>, Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <roman.gushchin@linux.dev>, Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>,
	Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	"Liam R. Howlett" <liam@infradead.org>, Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Matthew Wilcox <willy@infradead.org>, linux-fsdevel@vger.kernel.org,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Jiayuan Chen <jiayuan.chen@linux.dev>, netdev@vger.kernel.org,
	Kees Cook <kees@kernel.org>, David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Casey Schaufler <casey@schaufler-ca.com>, Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>,
	linux-security-module@vger.kernel.org, Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Eric Dumazet <edumazet@kernel.org>, maple-tree@lists.infradead.org,
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	Jason Xing <kerneljasonxing@gmail.com>,
	Willem de Bruijn <willemb@google.com>, Mina Almasry <almasrymina@google.com>,
	=?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org, Niklas Schnelle <schnelle@linux.ibm.com>,
	Matthew Rosato <mjrosato@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, iommu@lists.linux.dev,
	linux-s390@vger.kernel.org, linux-sunxi@lists.linux.dev,
	linux-um@lists.infradead.org, cgroups@vger.kernel.org
Subject: Re: [PATCH slab/for-next v2 00/14] mm/slab: mandate SLAB_MAY_ACCOUNT
	for __GFP_ACCOUNT allocations to avoid wasting memory for slab metadata
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
Message-ID: <awu1LR649K_1PMrJ@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Harry,

Harry Yoo (Meta) writes:
>While I tried to make sure the sweep is exhaustive, there can be a
>missing conversion. However that is not a correctness problem:
>the objects are just no longer charged to memcgs. Patch 13 adds
>VM_WARN_ON_ONCE in __memcg_slab_post_alloc_hook() to catch such a
>missing conversion.

This series looks good, thank you. But in terms of documentation, I
think we are a little bit light on where the SLAB_MAY_ACCOUNT
requirement is written down. Right now it's only written next to
SLAB_MAY_ACCOUNT in slab.h, but with that it's likely that people
adding __GFP_ACCOUNT won't see it. Could you also perhaps put it in
the __GFP_ACCOUNT comment in gfp_types.h and in
Documentation/core-api/memory-allocation.rst, which both still describe
__GFP_ACCOUNT as enough on its own? The comment above kmem_cache_charge()
also still says that only KMALLOC_NORMAL objects are skipped, so that
could be fixed in patch 14 as well.

I wouldn't block on that, but it would be good to improve this. I've
looked through these and am happy with them, and have tested where
possible so you can add:

Reviewed-by: Chris Down <chris@chrisdown.name>

For patches 1, 13 and 14:

Tested-by: Chris Down <chris@chrisdown.name>

Chris

