Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819C2606A32D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 13:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HUqvWM9S
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jky9m1ngSz30DY;
	Thu, 10 Dec 2026 00:58:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::122f" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796824732;
	cv=pass; b=ibNR9prsT1EE0jdeNYctqkuyZ7+p+m8lAbQ3mC7vhlDQmKUG+TV0vgsvoVhEs9CdUrxo+PYxe44/j9+/oeZjXFQt2Wm1nrIgA1DaG3CRzqFRj3WJPZ4Xn6fxEnlzO6xSVtX2QoNCSVHiAxefStOESLRhuU6TRnUbZY3UFHBsDrR3lw1LjKjk2M19XmYTsEwrxIYPB7wTv+LUOl2YZpQzMJ+HsCcDbbmLMQFwMRnGCQtkLVQhPthoPVmIOTAcyYKfbtlOo4NZA9TCZhxFy3ykhak99yTNzIM9M7qZ0HENBCqfrs6+wvLTjeB2ytzbh2bREu2fziHiBvaNq9mRuqlvzg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796824732; c=relaxed/relaxed;
	bh=KqnnWuYYYSbKH0g3q9eun95aLv/PyMmWXLajJgE7Qyw=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=ObkVyW6+3hB8b5pjmbeDw+bllajzh+4XFrkBaxdM9nLG82t1sx2DU3KgZWwGFPaF9U/rvUzNaksUaa9JNmpjhkRPZcv6yOE1UFAXunOddIwiqbQvgsW3FMu5JDqV3QMe+M79Pn8/J2Gf8cYJHuKNICYU7oBM4GaJwp5vZZZjZpJW8/aoN7933UP31Kpeyo3bA+SDPbnF5nW9NXsK+7V3qE1p0BLjP6mvy75WK6Tt1w4ISg1XhdyKNGV05/8VGea6//thfnAVVbAYEFzXH7OPoFb/OtYDzDStKnHzs51s+6agJqGg/cL7fzfaXjF91s10Zz6Z4aeAwxb5no/kqXF1Yw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HUqvWM9S; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::122f; helo=mail-dl1-x122f.google.com; envelope-from=glider@google.com; receiver=lists.ozlabs.org) smtp.mailfrom=google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HUqvWM9S;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=google.com (client-ip=2607:f8b0:4864:20::122f; helo=mail-dl1-x122f.google.com; envelope-from=glider@google.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x122f.google.com (mail-dl1-x122f.google.com [IPv6:2607:f8b0:4864:20::122f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jky9k5J9Cz30Cj
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 00:58:50 +1100 (AEDT)
Received: by mail-dl1-x122f.google.com with SMTP id a92af1059eb24-1b5cd9b3131so397752c88.1
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 05:58:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796824728; cv=none;
        d=google.com; s=arc-20260327;
        b=CFhSsvacYeb045WwMrIfzGLTYwc0dJHDvlk5X/LJ9gf6BsF3SYvy0AGmKsQS0CPwx/
         WXigmwaRITWb8EX5DQrGD+Stpoqeg2YbzR+svfs+tW6aQj/VLl9mQ+w5hKYmfLTFvqkJ
         PCjMWTetK1LU8Q5ka1R/U1ZrVH3wi8Vm6bz4OI3qnRXD3CcD8+tb++FWiHTOUY5gHCg2
         mCi/bgaNkyhDwUXVd8ilKoFMSiaTX4r7d8lHLs+op0P07boyLB151Kh+bKGQsOq4eufp
         yzK4o6MgO1odDaFm25Z3Yqf6cK5OR7Dd67PKWXkspgFGeqfaGFXfgSIsDiEIUqS/2vL8
         4R6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KqnnWuYYYSbKH0g3q9eun95aLv/PyMmWXLajJgE7Qyw=;
        fh=mGHFjG573nv3v3Gt1kWnIY1dpEhUm1buPQHa7ZCQRGM=;
        b=LFooblmTI0K6KhG5aKMSVGx/axuzumErPyMX6wpZx05M7jydU5I3EVoP0yfE1ZYJXH
         WqcZzUQYMx+fciXiwVVBfI5vwGp0Fu6YI8Ud+YQQu43Nr3YkBF3j5qWfaeUnN7mCMmu9
         6ei0vAChXGKCa5Zc98d8caAsdvB4/pe/WOFF9R9EAUJMUP8STxvq34u6EBW6wUXUaAKD
         nTdAc8LkYCJdlzmvcsfJNNcJWSWz3GXwkh5xfnqS9aaALqdM6lp1v7G4PfMeBOFWkF10
         mnmlIYGDXIv67Q8qAXG4J+qGR95AAYQgp15t3WBMJvY82L7t8DLlvnjzCqawSkR6PBl3
         tifg==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796824728; x=1797429528; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KqnnWuYYYSbKH0g3q9eun95aLv/PyMmWXLajJgE7Qyw=;
        b=HUqvWM9ScbnqLu+006QdCjbMwa5EMELCmGvz30a5Ij9jUnfdy2BUzgaEEcDzhrHvCj
         SvpposlQ9vKZKOI6CgOdB80o29cr1nbKVc4FkG7F9BdAdbNc4p2B+I7vKHeIKCDRZZa9
         g4XZnvjDSkBQGu/2dFnrFeL5S2RhQiiR6i+NFUzWtpeV0+v8kH0NQVPq5mvHESJ5Xp6V
         t0r2sukET98mwUPpSP3i6rK1wt97ymdTPQEK4MMocDWKHwpJaKkO5nqttVL1ZNOPomoj
         xtWY0sSt5oqH0ZZPh9Qer3yHvJRG6Lq50iTSzPkVV2KR8AC+qc+Lhg+u2UUkbV4kwvcw
         wIgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824728; x=1797429528;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KqnnWuYYYSbKH0g3q9eun95aLv/PyMmWXLajJgE7Qyw=;
        b=y81kf9yHKijyTtepkzMlJFpPbm916T6bgKE8il4U039T9vgYq+cf86sUyzfVU7jl75
         AjbXuT6SPFFHWViBKzUZcXC32sXjncn9v6y5XUygrp6mHykoLs2u3HzE1Kpv8SZ+wh1X
         wYLO9xDlWbRpTtACIlU+SbdAZnDtp+qpQ6qtlvLKnBjkceLZxBQ+QTHjHtf/Dof6svMJ
         cIvrmebw5iLDsqHWbxCW4D1jFWNq5A3/waVLv5a2ic7EhKlZVHpYkihMcEzAqulNkRxe
         tulQSQarVtr8kf71ZMOFU8gyIcA96vButmp+Ucbq5Nzo1ciN+48kyTJxjCva+AhqtVxY
         +uBw==
X-Forwarded-Encrypted: i=1; AL+hErHgSacPsUa12JZDRvkDGo7YFBR0Ch5AHEvIRzF9ufT9FXceDSs1lOUw2YyNjsIesYdZ9wI9IB+/gd4sznk=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/RZba0UQb6qpQmJSsQRGi5XMCb54YzZGW0yHZ6CUIOiVCHWTDy
	x2e7Q4Fq9SyOiZnx0lVTeLAVIwYdHI47RJ2dxVnttOXXsenSkOvBVrezQnVdqCUYd1XTH5AyNPG
	qE5vEMMk+MWm6YCGGgfwhPya5yRWYZw7rnSxQokD0
X-Gm-Gg: AZFdTZfrAmzeh6YMWBVd56NEux+iRIkFzzoHrtwMXyLe0KaC+AsXVgS4D3yoSWFrj5f
	fvRAsbZuPGuQ0BfZQjm9QSyP7ch6jaoYL4aLtOSsprSsZszn9gFkWg9PxEMlbGTB7uI3Ci3NRLX
	Xq6O0hTNzfWSI7QRsGugVQHRWL4KcZCA9/z1uHlJuDT9Atwv6x/vnqaLMqP9qPPDKKb5MCG0ZyX
	DNYC6p7xTTbApa0xii/3pWfMYed9dTHzUm9bbYD6Vf+cMEmc8GVl0kuOa3+/DhdXgSLKkMgt9Vd
	kgrsLS8lUUvQ0b24OPDv2dMIrx3de0gkIWEnAfL2knZgwtCoOoskqGDXO7kH+jqJGzbsdX282iN
	rWmRHh3K7mc8vaS0Ry3IphAD+kGZRQMydTpuvkWkhVRI7OzyUyb9J80iF4YmkRzUFyQ6foPE7us
	QZay4UWeBgWf8x
X-Received: by 2002:a05:7023:e62:10b0:1ab:90a8:87a2 with SMTP id
 a92af1059eb24-1b5f3822d89mr4988238c88.11.1796824727533; Wed, 09 Dec 2026
 05:58:47 -0800 (PST)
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
References: <20261203092728.157806-1-hao.ge@linux.dev> <20261203092728.157806-2-hao.ge@linux.dev>
In-Reply-To: <20261203092728.157806-2-hao.ge@linux.dev>
From: Alexander Potapenko <glider@google.com>
Date: Wed, 9 Dec 2026 14:58:10 +0100
X-Gm-Features: Aa3M54qos8fkUO7yD9uaqv-2zZrdljLlADAKs-E_70NwPJP818pphsq5fCYQzWY
Message-ID: <CAG_fn=VE4OEzL=qVa4xBzrDmOVxWcGSV8SUep0cobND1eBtmTA@mail.gmail.com>
Subject: Re: [PATCH v6 01/10] mm/vmalloc: allow the vmap unmap paths to run in
 atomic context
To: Hao Ge <hao.ge@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>, Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>, 
	Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>, linuxppc-dev@lists.ozlabs.org, 
	kasan-dev@googlegroups.com, linux-mm@kvack.org, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-23.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 10:27=E2=80=AFAM Hao Ge <hao.ge@linux.dev> wrote:
>
> The vmap failure paths can be reached with GFP_ATOMIC or GFP_NOWAIT
> since commit b186a94227b7 ("kmsan: remove hard-coded GFP_KERNEL
> flags") and commit 8da89ba18ed4 ("mm/vmalloc: handle non-blocking
> GFP in __vmalloc_area_node()"). An undo of a partially installed
> mapping has to run in atomic context there, and the cond_resched()
> in vunmap_pmd_range() cannot schedule.
>
> Give __vunmap_range_noflush() and kmsan_vunmap_range_noflush() a
> can_resched argument and skip the cond_resched() when it is false.
> The existing callers are on sleepable paths and pass true, so nothing
> changes for them.
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-178439@kernel.org/
> Signed-off-by: Hao Ge <hao.ge@linux.dev>

I agree with Sashiko, we need to CC/not CC stable consistently here
and in patch 02.

For the KMSAN parts (but see two nits below)

Acked-by: Alexander Potapenko <glider@google.com>

> @@ -152,11 +152,14 @@ int __must_check kmsan_vmap_pages_range_noflush(uns=
igned long start,
>   * kmsan_vunmap_kernel_range_noflush() - Notify KMSAN about a vunmap.

While you're at it, can you please correct the stale function names in
the kernel-doc?
(kmsan_vunmap_kernel_range_noflush -> kmsan_vunmap_range_noflush,
kmsan_map_kernel_range_noflush -> kmsan_vmap_pages_range_noflush)

>   * @start: start of vunmapped range.
>   * @end:   end of vunmapped range.
> + * @can_resched: whether the unmap walk may call cond_resched(); pass
> + * false from atomic context.

Optional: please indent "false" below "whether".

