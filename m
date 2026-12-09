Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 615FA60A2625
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 12:49:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J/JbQmRP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkwdv4Dwsz2ySC;
	Wed, 09 Dec 2026 23:49:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::1236" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796820579;
	cv=pass; b=o1Kzc/WChIAcijotrNxEGTflJhKOUsPiDPcAvcegTA06mAQN1yF1dC17QITTufcDut0Dtxuy/+eG7uJHLg7Zyoo2PB0LNJQp/EyfRrtzSzlBn9bjUD2rA0ucEuiCNnoxw8dCbdazMfpDFCihPHTetbzRJDPXW3SGz+gVuENttAZB+Vmw5zmj4YaYBDwvLHaCSL4gSPdxBsMiA9n4YCBH10B6g1ELs1u2LWTM4b7DILeERGudWlwWzX+yfgmud2SmjoU9RZ+0u/9feJ9qJ7Mz3VUU4aHL1h7f+Eds8ZSA0sVPgr6GQYNdwMYvjQZcRhUuINhcsdapNZyV4QQp7C034w==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796820579; c=relaxed/relaxed;
	bh=dhWXMIfRtG8wS0a2nVFmUI/iwtzxdAS/7KCPALbhx9w=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=G/jUWJbVgN8k+f9JY12GgxypiK57+hh6EM1C6tX2DQrB4tkfn6I/Xn1hgg6PNlPr4fCDqHwwCs5D7Ei2azgH6+GCjR3ojTxXfOTME2VcG3slcDK2tuyAU+bBS8f0+f/cBtZqJe9etqtV4zdGnLFuhZ4gq5RiZ3O4PgOvduU+Foy1qa4ljDKt42+SC1vIJfwNKnPU912ja6iY5h/yNy+HQeQdOd2rm4RbHM2RRr5HAaOMypfcxbLQDEU/U37WsnfNbKqiEsYfXvxjgEnAmPzV8eU1zi8vUg0xvNtEoRwbZaQWsHwNV4Whh7xNpM3I1pVBH0RSmBy7GS3a3gr6pcsj9w==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J/JbQmRP; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1236; helo=mail-dl1-x1236.google.com; envelope-from=glider@google.com; receiver=lists.ozlabs.org) smtp.mailfrom=google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J/JbQmRP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=google.com (client-ip=2607:f8b0:4864:20::1236; helo=mail-dl1-x1236.google.com; envelope-from=glider@google.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1236.google.com (mail-dl1-x1236.google.com [IPv6:2607:f8b0:4864:20::1236])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkwdt36pLz2y2T
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 23:49:37 +1100 (AEDT)
Received: by mail-dl1-x1236.google.com with SMTP id a92af1059eb24-1b5ffcf160dso582133c88.1
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 04:49:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796820574; cv=none;
        d=google.com; s=arc-20260327;
        b=m2/pVVZuS6xfM+gF8FlzmBDHI88Q/sMg9Cz9RApoqffOR6I2Ih2R2F5A3gO+QaWv1N
         Iscz0VZpQNs86qKB1Z+4CBT63ZSPvK6vm6gmqdklt0vF7ZXzRjxwkjhV1Dcf+5ikOAxo
         8vPHlvzgW+8wQ5x2XjQSnEFZJe+RbBjoCcz4gFTFTop8f3Qlbpz9JilNQNbjBqNclYoj
         EgqhXTsFHKwItV3UYK4chb1kE7+mguD8d7k0IQItWK2HYW2v0lS9tp77/bvecrbOiB23
         XLUFcA7VrnQiNXFlIICQyzlbO7++B3wOkIMK76vTRdQ5Edg1WccnNy6MvOAeLSkS27gd
         htQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dhWXMIfRtG8wS0a2nVFmUI/iwtzxdAS/7KCPALbhx9w=;
        fh=WSgQXijARuycP5CxnxcoovYEGoL2zSdACWgQgGx7zUI=;
        b=XywZgo2YrGvRIUvlw9sCmJNNDyEaOtq3smZwHkvTjGO5v5LPjr7axosxkc57GkrBZW
         i8wlbaazQbMkrAgH0DlfjRG/+UJvfvwwVPMGmhzgfX9JNbIFJpFc5FwljywMBFXaRJUI
         6fFa4k9eLegvzS0xog/HWNIiZHXrql0DAc15tMIk+sqPOjgSlpfWuGpZ6HEYngXrTt4F
         oUWbg+i/5iJkY50O2lnFbIrrLQuuS2jXu6Olh4mng08zUuDbP7WjEPqm1oBVisi7SA1e
         tG7UcDH6pW+BJVT3mCmBrCW5zrURBOeAINmfQsT1XOE9zafo7QWtLhAZjkazSchZfMGU
         egOA==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796820574; x=1797425374; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dhWXMIfRtG8wS0a2nVFmUI/iwtzxdAS/7KCPALbhx9w=;
        b=J/JbQmRPzNehDXuy7UoR9bqft+Th5tAGqde7SPUxP4X3HXM87TdQeQypMnAbB8+03L
         m3u130ai4ty/FGrI19+NWlz39Sv+w2QDsmyIC9EIDbYtX9HcXrVqkWucIfdL1JcaPd9P
         g8uxZ8gGF9eMVoYeUt0xao9Q/kfH3YU6JNB1NONXgplIyp5lxjmh0f+LgS5k0OSVChjj
         4mKyAORdUo4WSpf0T5AVYX35ARHSNgfySogzlUkCkYEpli/9OWpTiraf2SKIgbF76Xwh
         DbJYJ7rxX3DGaLcJapsGNPo9+pjhn11KrNc+62VcBGiv/BUyXI+5NSjGxdypPqtdesZt
         ZIDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820574; x=1797425374;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dhWXMIfRtG8wS0a2nVFmUI/iwtzxdAS/7KCPALbhx9w=;
        b=qqlI7k6G2BW403xqSb7NKBuAY+GHnr3CCuPbGjh4o+h4ivjVqkY+kQJfNh5HyyUcTA
         WmJp+R/Txil33gyYbohAmYUjtWD2blFRV4OEaXGlyNiYx9AS94/oAmCeUI34qLgrPSS9
         GewqNj453pU/AAnWJh/LXinYkEvw6a+Ehf79HZD3mn55zFitZVYjWOeNmjX+ednhK1wy
         TNmQEsZm+Xrwup5H6ZLK4r01Hk8ktBNSm82gNjvwcZll4rgtujwK9GAfYMRgezwGOd9D
         +6SvsVnn16q/wVtkPiXbOxcZCvFyl+d09DTDJsP345EIDkyDdA2zozE3ddsoT5nl8XWA
         Wr9g==
X-Forwarded-Encrypted: i=1; AL+hErHWChE2FbSxXW48CQAiJXZOTFpiUrUM5PhscHJ+/FmbDNeyXAwtPm8/ex9aaDEgYDk9OpYY2hW6O0JRjKs=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/3W/ux0awFqYvLE5JPy27E23PwBwgfrq0K+EYklW4TqPOQzf/h
	VBe5Xn/ijQtG6vqIEursI5FehpyAp1NmGWhb2DOAHfPLOelBRl3Ja67HAkHabC34O6IN1cQ/SC8
	FrrCoj6CtVIGnf9h/yseTOxshrX+sZyBW3K2szTbU
X-Gm-Gg: AZFdTZdQGLCLg1679fkl6kXCI9Bo4FKQ2MOOAxuluV1qsf1xnbyoc1cNsUtRzVIJAUb
	mjpm0FxlJofCGyymIPQl+cNqaev8JoplcUMf5ZeQV70UAu9kQgsqK2wmyH3Mr83vsCZk8UfTB16
	LrVVAWhtiahnbwQgkNW1DUaUGXPA81ZUpJupHLzmkTPS6SjxTpXMU7oIk+5fKo69PB8yoBkGHWu
	r4MHR8vHNOL45HVozyZ5Vqgh3ISxi/dQvaiZSLziXBIcwECqF9UrUmQSh1LePKPU2rYj/Qrv/rj
	ASbpCTWIhS50/SmHLHFFIyANU3oEWiiuFg/23BFuatc2NGIGl8gXAq1bn9UJdCFQUvDxxgpEWX2
	Y3O05AIPk7lresdi6W2j40fao6ly8BUt+qmX944ruXYuVjhPWPWY08S8xkhHiTLQmQ3nHlPtUdI
	diMbGQlU5ubVSx
X-Received: by 2002:a05:701b:250e:b0:1b5:c931:c2e with SMTP id
 a92af1059eb24-1b5fe82cf48mr2116158c88.17.1796820573528; Wed, 09 Dec 2026
 04:49:33 -0800 (PST)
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
References: <20261203092728.157806-1-hao.ge@linux.dev> <20261203092728.157806-5-hao.ge@linux.dev>
 <axksD0r1AqjKsBUx@milan>
In-Reply-To: <axksD0r1AqjKsBUx@milan>
From: Alexander Potapenko <glider@google.com>
Date: Wed, 9 Dec 2026 13:48:55 +0100
X-Gm-Features: Aa3M54pwo0t6_g6hOTKrSUrEE2WKNsFRNBT_Wpy_9tU-dzdsBEZc3FKwYnbXXgs
Message-ID: <CAG_fn=X4=u-84Gbc7yj-78+qv5KnO4-giKVyx22mZ5bwm6BGtA@mail.gmail.com>
Subject: Re: [PATCH v6 04/10] mm/kmsan: fix the metadata cache flush ordering
To: Uladzislau Rezki <urezki@gmail.com>, Hao Ge <hao.ge@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>, Dev Jain <dev.jain@arm.com>, 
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

On Wed, Dec 9, 2026 at 11:23=E2=80=AFAM Uladzislau Rezki <urezki@gmail.com>=
 wrote:
>
> On Thu, Dec 03, 2026 at 05:27:22PM +0800, Hao Ge wrote:
> > kmsan_vunmap_range_noflush(), kmsan_iounmap_page_range() and the
> > error cleanup of kmsan_ioremap_page_range() all call
> > flush_cache_vmap() after the page tables were cleared.
> > Documentation/core-api/cachetlb.rst is explicit about the order.
> >
> >     6) void flush_cache_vmap(unsigned long start, unsigned long end)
> >        void flush_cache_vunmap(unsigned long start, unsigned long end)
> >
> >        The first of these two routines is invoked after vmap_range()
> >        has installed the page table entries.  The second is invoked
> >        before vunmap_range() deletes the page table entries.
> >
> > Switch the teardown paths to flush_cache_vunmap() before clearing
> > the PTEs, and before the metadata pages are freed: a dirty cache line o=
f
> > a freed page may be written back after the page has been handed out to
> > somebody else. The iounmap side does the flush inside
> > kmsan_iounmap_pages(). The successful install path of
> > kmsan_ioremap_page_range() keeps its flush_cache_vmap(), as it runs
> > after the install.
> >
> > Fixes: b073d7f8aee4 ("mm: kmsan: maintain KMSAN metadata for page opera=
tions")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Hao Ge <hao.ge@linux.dev>

Hi Uladzislau, Hao,

The code change looks good to me: calling flush_cache_vmap() after
unmapping was a copy-paste mistake.

But since KMSAN currently only supports x86_64 and s390, where both
flush_cache_vmap() and flush_cache_vunmap() are no-ops, we probably do
not need Cc: stable@vger.kernel.org (and you can mention in the patch
description that there's no current bug per se).

With Cc: stable dropped:

Acked-by: Alexander Potapenko <glider@google.com>

Thanks,
Alex

