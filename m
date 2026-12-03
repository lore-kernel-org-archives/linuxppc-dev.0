Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1BC606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 21:31:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fRe1cS+u
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgSVt5Wbzz2xLs;
	Fri, 04 Dec 2026 08:31:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:203:375::43"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796310176;
	cv=none; b=aaVvslcpLIsvXhg90roGkdguISvpoAkWUf+XdaXf8++HxKJ4dc1Qx9wxWE+4JBwWk02hRx9HN1ithMqponenKh85P5mBsRzKqPmGLlvTL8q2G3Xo0evGuO7JkuEV+qie3Q/euPlcaZvV/t/STIvaDPbE4xlcF0efj6t9hmH9nexbL88bfZSJQHgZ84hzCOKEdGfwthddYLnYZ35iuUFwhHuc3MbsAoy8/rynthvxz5Rq09/S69NkjXe9Xnb6NThuEHNnCvhi8hPJVC0DRhlnJ3HUsNjTJnCs/xEUyo/8Cdwk4gXRyPBcS6kURDXxTnMI3vMiVzxTBvXtmQ0Pyw9OzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796310176; c=relaxed/relaxed;
	bh=V7SCrIhwujnY2HkOncONxs7M7ohZk3fLlk6xY4QxqXs=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=DjPQ9paDeoTSq8S9AKgKwW4cYxGk6q0E4PM2MLFD1SY2+VYzmkuNYR9yC0g8/OjaMXt0k5pJyLH98o2qOUkVz8vXRgi8CEO//CzdVCbhC15zfN3DPtdwirt05TamOuUnxAK21MbnddMeidP11fl8vUlwMid+9/NBoHENwRiGkzcioWLH/Q1vvMF8ydXZqUmkZ82mcBxHKBS8k+8s/ifd0tuTUmT7rqPoq9m0VRYc9GFZb7Cl0Xc7hpmQ1FTVRV9uPWUIyytzgRpKnP5FnHq7lK86e/u6qYUt+z2aCw6db9rhmT+y/tNT/W0VlRy2/ZO4qq3FVQjCtztZJxvnyT0MMA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fRe1cS+u; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:203:375::43; helo=mta1.migadu.com; envelope-from=hao.li@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fRe1cS+u;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:203:375::43; helo=mta1.migadu.com; envelope-from=hao.li@linux.dev; receiver=lists.ozlabs.org)
X-Greylist: delayed 318 seconds by postgrey-1.37 at boromir; Fri, 04 Dec 2026 02:02:52 AEDT
Received: from mta1.migadu.com (out-67.mta1.migadu.com [IPv6:2001:41d0:203:375::43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgHtN5TV5z2xKx
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 02:02:52 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=dBh6ss7iklwS2EJhIWOEtKnA5Hkr2R2LiT8MgTp818I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796310154; v=1; x=1796914954;
 b=fRe1cS+uz/3lrYCrlWjIjbJDTLAE28yXmDAXBu1x9JVPcmGGydu54CkxTQ1BT15h2yDkQ206
 l76soPbSA7vQYRLt+OjJ/5NQkcJLsmzPXGsSShAfW6XUQI2gVR7NcKGVCknYPweNcDCItXHrn9d
 BgFX8D82uxrn2gW9vUE8fUlc=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id d411ee7e151e7e23;
	Thu, 03 Dec 2026 14:55:42 +0000
X-Mizu-Trace-ID: d411ee7e151e7e23
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:55:06 +0000
From: Hao Li <hao.li@linux.dev>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	"Liam R. Howlett" <liam@infradead.org>, Alice Ryhl <aliceryhl@google.com>, 
	Andrew Ballance <andrewjballance@gmail.com>, Matthew Wilcox <willy@infradead.org>, 
	linux-fsdevel@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, netdev@vger.kernel.org, Kees Cook <kees@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Amir Goldstein <amir73il@gmail.com>, Casey Schaufler <casey@schaufler-ca.com>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, linux-security-module@vger.kernel.org, 
	Richard Weinberger <richard@nod.at>, Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Eric Dumazet <edumazet@kernel.org>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH slab/for-next v2 08/14] powerpc/mm: specify
 SLAB_MAY_ACCOUNT for pgtable caches
Message-ID: <axGCrkl53C9R6qxj@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-8-7c680f02a734@kernel.org>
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
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-8-7c680f02a734@kernel.org>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 09:37:09PM +0000, Harry Yoo (Meta) wrote:
> User page tables are allocated from PGT_CACHE() with
> pgtable_gfp_flags(), which adds __GFP_ACCOUNT for non-kernel mms.
> Specify SLAB_MAY_ACCOUNT when the object may be charged to a memcg.
> __GFP_ACCOUNT without SLAB_MAY_ACCOUNT will not be allowed.
> 
> Path: copy_process() -> mm_init() -> pgd_alloc()
>   -> kmem_cache_alloc(PGT_CACHE(PGD_INDEX_SIZE),
>                       pgtable_gfp_flags(mm, GFP_KERNEL))
> 
> Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
> Cc: Michael Ellerman <mpe@ellerman.id.au>
> Cc: Nicholas Piggin <npiggin@gmail.com>
> Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
> Cc: linuxppc-dev@lists.ozlabs.org
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  arch/powerpc/mm/init-common.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao

