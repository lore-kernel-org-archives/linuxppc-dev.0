Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 933C4606A32D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 16:59:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pkk2OW8L
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl2BY6N9Kz2ySb;
	Thu, 10 Dec 2026 03:59:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::1233" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796835589;
	cv=pass; b=lRGCG8PEIAppQF4psj8oiZ8FLIh9e9F6e3vFtZ09KSq1gLLuX+bOWTVQY37NPJ7/RTX9xZLnUfx1HD9QOkBQljV56BmDzZi2kiV8uLHlD+mOSn3vLLjR+ipDx2kvdEWjt54SXV5wNKtqBrEIOvWtGFzHf9XhQ5NvspajnFVUYv2uX++GfkziC7/m7RubEZsyM31GVW0diRMwKLDQJTLDubjUOexs9DS6nfnkmxmJutyli4cWedmDKc5kjx8gkSdcrFXQmQsL8qu9A7z28svxPYBVeuO2TeIDMWAB/dATtC6L1fb8+BW/HexN2z+QV9YS/2Cj5b3AKm5znd6JFpMUOQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796835589; c=relaxed/relaxed;
	bh=EVsufkOOHvliabjABADCe90c8a04A9BKfgXwQw2WtUQ=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=LjUqRe3+YoTJYknQ/B/MJuWAiFAdcFoc4gmaaTsnpeC2BFM+6oXFQDfZgAt7Z6/p+YyzlZPdcOQrmNXOqchtbnq1c0L0p4JKnpH+504CjcopBldlT5cOJKyuFuPssbUE+qx1zbX3dA+6r2NwihE8Yq6J9r1uyebGJr+7n779FltS9CVzptSuWQGwzjsSAd0DWDxDvB0hQmudiiC+LDa9NzKH1qr08J4j7fOFVqKtnieKT6uKIgisLAyqiLcBNfHu8l5e6QIB63WlJhz0uYHjHTeTSkEvzR7GuDGIW5sJALdXM38Ch4lRpuMOvesno7V3JmXJRh+k+3lk654o4GvDDw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pkk2OW8L; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1233; helo=mail-dl1-x1233.google.com; envelope-from=glider@google.com; receiver=lists.ozlabs.org) smtp.mailfrom=google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pkk2OW8L;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=google.com (client-ip=2607:f8b0:4864:20::1233; helo=mail-dl1-x1233.google.com; envelope-from=glider@google.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1233.google.com (mail-dl1-x1233.google.com [IPv6:2607:f8b0:4864:20::1233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jl2BX0jXMz2xqv
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 03:59:47 +1100 (AEDT)
Received: by mail-dl1-x1233.google.com with SMTP id a92af1059eb24-15ea896ddc8so1608876c88.0
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 08:59:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796835585; cv=none;
        d=google.com; s=arc-20260327;
        b=evRYOUKugkZIN0WfNEAfC2ni6tEb9IiLoSc81YU+6fX0yQ7/jXK8OZhh8KBplwsfhp
         lq82BjhlXGIl3JLx27ocd42RXdbZXprrmILgpjDx0RTbOs8uqVYGwUpp55/tSUtKzII7
         2sxJAUYIR4SIkbAEhMQQgjtCeYRdGnVLhnlvo0tKlU8qdniy/qirTFitD22XoR04uDWY
         +XDd5DqVlCigagilbjxg+xGis8LTlKQTf4pQ0UjrjkPy2JZaFAYUEnY7zmHN9UDhmSUQ
         TZg4J4C935O+yBtK9sjeoHnqvBUo++d0rcdUsOjipUwasfk5xMt906B+WGLgYEmOD/3S
         PJ8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EVsufkOOHvliabjABADCe90c8a04A9BKfgXwQw2WtUQ=;
        fh=vjJsZ1+0lNiFXkTP8Xm3OMQvnDP54m60kY5ymp0jf+Y=;
        b=L34Wle3WhKuma4qKcksSbKsTDR6UxkbRu9JobwN+z6c9OPJL41go3+seWSySimlf23
         iPw5ykgEdKqsdm19JucHjRCnDxmtDIGBkbg9XeKWm4tEZrlSCLG3Wpt9o24tcNELqEIi
         hQlAbZHlYvanqSzd71AkIBaHZa6HFdUhfZ+fPdOkGRm9O0SYoQZeFpFwk5PLb+dpP8l2
         SthnXCOJjI7o6YhTUgueCKbveMViDHF/huxwWlzrzPQsmD9R6rF7f3Fojd9tV9eKLGID
         3BL2vIJchCqTfF10xBvcie9Pr3ILG4XtYswuVF7KAWgJIMGKiuLQImqRyuOd+utesh3Q
         5oTA==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796835585; x=1797440385; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EVsufkOOHvliabjABADCe90c8a04A9BKfgXwQw2WtUQ=;
        b=pkk2OW8LNFAvaE9sOIMG2signCxlUI4FtdEtSuImCT1IUvPlVGZ8lvCieo6rKLQGmK
         VV+Xk70mxKHRIkDj0PpKC+xUKYgzbRHurLJz6Idt9wOqLSU4CYqC5ZWtwDGZ6bknFtbH
         3YrQNKR0qqWNkdE+1U9ipwVrAhyKL9uR4DvZYY5ycw5qDJ0CT0EffuIHA47MbfqWHBgR
         yWFX/RWU1g9azASyzccRrkEVotW0w8jliBoyelrS2we6busF3OVWBtrlIbVURpJqwdTk
         m0nCZmUnkTB35z2X2dVVPEMUontth9eR4AwChSpmmhtjJBa/hRTZC/BaDhldsOmIPK2e
         Mfdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835585; x=1797440385;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EVsufkOOHvliabjABADCe90c8a04A9BKfgXwQw2WtUQ=;
        b=ywpUADRGR5jntiSQVVesNrPQfr+v4jBFhUXx8GAAPkxV1XNbL0M63BivtbtmFHjabm
         rhkx7GQ0eMwqwi/J/9rIeIxP+SzcS+GjrBYif7dpcN1KxGkJonNYz1Th2RIXd9hugtgz
         4srDGV02njCEchKJnFypBvwLsU4/uursxfdWwpVk9DpwXJNMKe8Y6NM5sTlvOaIr5CZk
         cTmHFOoGJlnvGRupdTSzoN2Jgkb3fdtVMUVXfHgl6d5xh1sCYXG8lbcZzDHaEC9BU5y3
         TFFXh+27HKeGWx6zLmZ0WxR+Hv1mBC3Nf2+BnbSLk4F+6/rAxffmryBAfK1gld8SZJm0
         k6Tw==
X-Forwarded-Encrypted: i=1; AL+hErHh7TIMKeD5jlplBFBEmWt4AqjfcUaiVW7JpXedsEf/Ah4JvHb5KkRDhVtQeT4t5N/0MlrcjLNi3n35iwU=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+llrLmRSAuc0ruTQWXcrDNORSnb+hAEascfOgz83QfmYuWXOm+
	4uvfdZy5CDchedBjJroEvjHAVZZp5WeBinSqaPNSRwdXNnbzNAvMmytD8AQKrfNXyCv6UP5oQpN
	LPiDqXG11UD7W5cHyCdX2yin2+OniOOWSMsA3rCTz
X-Gm-Gg: AZFdTZeapkG8E7YLnG/LTbKLlkSN9/kHvqsD2FaP4fa7i+q3COGrbAPyZtuK+c7c4Ul
	52+mW87dG9ehmTvxv84ydLrPTlfiOnO+dDnlOCEOcYnFKb5ewd9AFdO3GOeQS3+LnGt2fCui1il
	VGLgTsBBHwDyhZGj/Z42oBlWILm64vzUcLEkRKOsOAbDebUqB1rdipqbn3zBiteirKnGzO+zon5
	+XpuflrJeUxJ2FhBqXGSSNqcn+C9q/hqfU3iqYjRxGA8W/vj2ErMD2/jDXJE3kCashPi6EB0rKO
	Hvkdo7+3XTRXr+LmdB3jzKcaa0U4gHhFSYAOkMyrACEhlqb5qIVYgTitW39ha3HhzDx+FSa6xkV
	949IILFw9Y+Uvzy5dR4r+loXEnAClAQ9075JOwQS0aCjp+lMoO5i5vbTyt/Cj0s9yjDgT/Fa8GL
	joOhOQ4RTJyTE24Gpo7ZDa/HUZAafv5qLRS3ZH
X-Received: by 2002:a05:701a:ccd8:20b0:144:fa57:c617 with SMTP id
 a92af1059eb24-1b5fe888bc2mr2621244c88.34.1796835584307; Wed, 09 Dec 2026
 08:59:44 -0800 (PST)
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
References: <20261203092728.157806-1-hao.ge@linux.dev> <20261203092728.157806-3-hao.ge@linux.dev>
In-Reply-To: <20261203092728.157806-3-hao.ge@linux.dev>
From: Alexander Potapenko <glider@google.com>
Date: Wed, 9 Dec 2026 17:59:07 +0100
X-Gm-Features: Aa3M54rLiUkN3zoX596FJKm4Fq0ErjgtMKEP60HnUg8Fk5OCFHP_zCxq1VNK51g
Message-ID: <CAG_fn=Xde25JscXTXTMjMAOKJySOtUFGYxeYJdhEtngq_Tax5g@mail.gmail.com>
Subject: Re: [PATCH v6 02/10] mm/kmsan: undo the shadow mapping when the
 origin mapping fails
To: Hao Ge <hao.ge@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>, Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>, 
	Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>, linuxppc-dev@lists.ozlabs.org, 
	kasan-dev@googlegroups.com, linux-mm@kvack.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 10:27=E2=80=AFAM Hao Ge <hao.ge@linux.dev> wrote:

Hi Hao,

To confirm Suren's reply on the v5 thread, skipping the metadata TLB
flush in kmsan_vunmap_range_noflush() on the lazy-purge path is
intentional. Vmalloc shadow/origin pages are permanent per-page
metadata (we do carve them out), and kmsan_vmap_pages_range_noflush()
flushes both metadata ranges at map time.
(FWIW, kmsan_ioremap_page_range() is missing a matching post-map TLB
flush when ioremap reuses a lazily freed vmalloc VA after a small
INVLPG purge; feel free to send a separate follow-up patch for that if
you'd like, no need to add it to this series.)

> kmsan_vmap_pages_range_noflush() first maps the shadow pages and then
> the origin pages. If the second mapping fails, the first one is left
> mapped, and the callers do not roll it back. The next vmap of the
> same metadata range hits the stale PTEs again and fails with a
> WARN_ON() and -EBUSY in vmap_pages_pte_range().
>
> Undo the shadow mapping on that error path and flush the cache and the
> TLB for the shadow range.  The mapping may still be cached even though
> nothing accessed it, and Documentation/core-api/cachetlb.rst requires
> the cache flush to happen before the page table change and the TLB
> flush after it.
>
> Fixes: 47ebd0310e89 ("mm: kmsan: handle alloc failures in kmsan_vmap_page=
s_range_noflush()")
> Cc: stable@vger.kernel.org

We need to consistently CC stable on all the dependencies.
I think it actually makes little sense for these patches, as KMSAN is
a debugging tool, but feel free to keep the CC.

> Suggested-by: Suren Baghdasaryan <surenb@google.com>
> Signed-off-by: Hao Ge <hao.ge@linux.dev>
With the stable tag sorted out:

Acked-by: Alexander Potapenko <glider@google.com>

