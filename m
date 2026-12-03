Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED9D606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 14:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nUDavRdK
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgGzk2QKCz2xLF;
	Fri, 04 Dec 2026 01:22:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796307746;
	cv=none; b=V0xUPNXgTf8GesOmZ7AMSFFrlPN4+HSD20QUPxZWVMG0ffslXCkgSynScEV3AbuUhCT2MbgZLT5TNCDg+hQw3K+Q6Qf3kf+FvwPzVHFtoRLzhko0HqqX4L+JQDGXT1PizzBUw1/FW1pSnTAdL3mkzdNr/Ybg8IOraahB/ZAqRXG6keJ9EeP8YB8/HpQQbH/XrLzEhpqO5HqVd6UG06Djrp5WpB6dVXyO+eiToEZ/urpHQ4kQqUSxNpHYvVggEm2dQL6PIx4yYVq/uMiefrMFUCCdqKnBlEk+1UurFTXdRbq2euCseUE3jVOXSnTCr5nW1wVboMAXFwvzpYlXyDb+TA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796307746; c=relaxed/relaxed;
	bh=yEU1lfl6KrHU049Hk+SPDs9T5gXGuA6VdF118whOtkw=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=P8xMCEpYfOFjDsgVUmk+9GcVMDHS+JO/RZV8u1IzNraWXz8+dVWl1tZgpPz4CtP9CMdijoRfzivKPF2sGnqNWoKzj37Z66DB14ltkF+eB3B2U2BgxkL8qSXZm6ee2AaJ/ECwYct4RB1jfmOLEXBfIDtp9xLZ52J3EuKY09ANvPfwfpeRxjAUZ6xF7xhBps4WzLSrGPPU8Q2gTYrrnmz89e3b99VXWuZIxPqvjA7eBhHV62E+kE2zBLDVelA7FraTsf56Y6ORU14PTf2RBnd/fY4VwUVS7AQpbN/54hMLDLwT5GUBtX/OgqIZRk5acmU3Hjy3kQWWY1bo5eCusOc0gA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nUDavRdK; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=harry@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nUDavRdK;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=harry@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgGzj4LwMz2xL4
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 01:22:25 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E020D4369F;
	Thu,  3 Dec 2026 14:22:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F5521F00893;
	Thu,  3 Dec 2026 14:22:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307742;
	bh=yEU1lfl6KrHU049Hk+SPDs9T5gXGuA6VdF118whOtkw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nUDavRdKohh20T9ylgZbeJcsnbDm62XSOUv+i0AJNYSzodj894BgW+3l+vmzuBhf9
	 7ddJnzxAQzHdPwzP4zT5zjcxnHjiQpe63l4/b4hP8do6I3B2mjYEOUvfrZnRFDkeLm
	 mJUlOHcyrzaNFZldBqBU3lloxQGHy9/Jy9vV0FobbgzjEHisSuuzbTMcDBcAqwrMvN
	 fkgFH0mUma34BeNPktSwjm1HR/e5DJWrObdgJyNYfwbGmCBGhLkYbp6eN76i4lRDIC
	 kjWJrVJXsrN7baYhynZLxx/Dgjq+J+mfRZ4D0uNqtf2xvKrzMCbgjeTqq1q1kwtGfT
	 KPbst79UBWB7Q==
Date: Thu, 3 Dec 2026 14:22:20 +0000
From: Harry Yoo <harry@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com, "Liam R. Howlett" <liam@infradead.org>, 
	Alice Ryhl <aliceryhl@google.com>, Andrew Ballance <andrewjballance@gmail.com>, 
	Matthew Wilcox <willy@infradead.org>, linux-fsdevel@vger.kernel.org, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Jiayuan Chen <jiayuan.chen@linux.dev>, netdev@vger.kernel.org, 
	Kees Cook <kees@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Robin Murphy <robin.murphy@arm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Amir Goldstein <amir73il@gmail.com>, 
	Casey Schaufler <casey@schaufler-ca.com>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
	linux-security-module@vger.kernel.org, Richard Weinberger <richard@nod.at>, 
	Anton Ivanov <anton.ivanov@cambridgegreys.com>, Johannes Berg <johannes@sipsolutions.net>, 
	Eric Dumazet <edumazet@kernel.org>, maple-tree@lists.infradead.org, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Jason Xing <kerneljasonxing@gmail.com>, 
	Willem de Bruijn <willemb@google.com>, Mina Almasry <almasrymina@google.com>, 
	=?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, linux-arm-kernel@lists.infradead.org, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
	Niklas Schnelle <schnelle@linux.ibm.com>, Matthew Rosato <mjrosato@linux.ibm.com>, 
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, iommu@lists.linux.dev, 
	linux-s390@vger.kernel.org, linux-sunxi@lists.linux.dev, linux-um@lists.infradead.org, 
	cgroups@vger.kernel.org
Subject: Re: [PATCH slab/for-next v2 00/14] mm/slab: mandate SLAB_MAY_ACCOUNT
 for __GFP_ACCOUNT allocations to avoid wasting memory for slab metadata
Message-ID: <axF6WzWBZpoTnpXA@thinkstation>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <awu1LR649K_1PMrJ@chrisdown.name>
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
In-Reply-To: <awu1LR649K_1PMrJ@chrisdown.name>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 28, 2026 at 09:16:29PM -0800, Chris Down wrote:
> Hi Harry,

Hi Chris,

> Harry Yoo (Meta) writes:
> >While I tried to make sure the sweep is exhaustive, there can be a
> >missing conversion. However that is not a correctness problem:
> >the objects are just no longer charged to memcgs. Patch 13 adds
> >VM_WARN_ON_ONCE in __memcg_slab_post_alloc_hook() to catch such a
> >missing conversion.
> 
> This series looks good, thank you. But in terms of documentation, I
> think we are a little bit light on where the SLAB_MAY_ACCOUNT
> requirement is written down. Right now it's only written next to
> SLAB_MAY_ACCOUNT in slab.h, but with that it's likely that people
> adding __GFP_ACCOUNT won't see it.

Good point!

> Could you also perhaps put it in
> the __GFP_ACCOUNT comment in gfp_types.h and in
> Documentation/core-api/memory-allocation.rst, which both still describe
> __GFP_ACCOUNT as enough on its own? The comment above kmem_cache_charge()
> also still says that only KMALLOC_NORMAL objects are skipped, so that
> could be fixed in patch 14 as well.

Ack, I'll adjust the docs part.

> I wouldn't block on that, but it would be good to improve this. I've
> looked through these and am happy with them, and have tested where
> possible so you can add:
> 
> Reviewed-by: Chris Down <chris@chrisdown.name>

(Assuming this is for all patches 1-14)

> For patches 1, 13 and 14:
> 
> Tested-by: Chris Down <chris@chrisdown.name>
> 
> Chris

Thanks a lot for reviewing and testing, Chris!

-- 
Cheers,
Harry / Hyeonggon

