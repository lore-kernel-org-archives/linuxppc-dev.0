Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6699C606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 01:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wggEipQV
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jn5qH0pTlz2ySS;
	Sun, 13 Dec 2026 12:50:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797126619;
	cv=none; b=ab+HXoN618rSv47GOxCafJ5IpZ4ZQlNki58M3YQkV79IJ+VTYN1lxx6iF0bBuof2UI42QKOmCkDDxrt7wx3LxND7HA9bSAGqVwzBlHrfai2/+xM84pVv1d1q5Z3soXjyyVpZLZH9hxIGRdWWqIxvkeiZ05FYbWM7vt0f9y8VZwb5G0u+FhZvp0jWeT4p/wVEVN7SRuptiKmpn3hlIvbXZAKEqd/rE5DNZsEDcEXIrVaXBIPcxTwISoOhVMK9ienVNr6TnLthnQM4KlgTWPJnViDl9HjLCsSeqKDEYCStZIpt7KZzw9bhFtY2dIYxLaC70xrfzCy11c/KE4ELpaEa6g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797126619; c=relaxed/relaxed;
	bh=0dlGtTTHWXYOfTaT3kFBQLh8E7lCNdFYYEAfNE9xxeY=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=K8QjSyRPS0sP5Dc9qQESQpsRkce4iCMCRgizdBWcE0M/Hda2idHGqtlmrBe16YQJMJ0MUAcpkx99/j4Y07n3kYm9VfuKrz3V0rN6MtyWeVZ8VPfcsVGWYdXYUAtk7g2YxYPtVv+D0n80mENFLAX/m9U2K38jaQ6mC97rDx8NUWYucyWuJdKXkrZdQ2SsYXauhHBEJdTPaRSgJZW5ICN/fvFu0VYKgvty7n+Tfz8cb8FtzwlNxY9W2b/v2o5pugMml5hernf6vYyJwCNjbcmnXXqXjsvXp01VR1Iovz5IHb5o6ZM28ILVzaCvaPzb51Fm3otcGiVJcUq6TTUns2BsSw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wggEipQV; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::132a; helo=mail-dy1-x132a.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wggEipQV;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::132a; helo=mail-dy1-x132a.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132a.google.com (mail-dy1-x132a.google.com [IPv6:2607:f8b0:4864:20::132a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jn5qG3vcwz2yMn
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 12:50:18 +1100 (AEDT)
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-386ab9ab619so3459944eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 17:50:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797126616; x=1797731416; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0dlGtTTHWXYOfTaT3kFBQLh8E7lCNdFYYEAfNE9xxeY=;
        b=wggEipQVwr8zJx6Gp/ZFvnKel1p9xkRbrk5/u1BP+RUTNnLZfwB7I4D0L9xdW+rWF4
         ldh4feC53asOaRHAc7jJEEa7LmEdw1ZEZOkHCrAuEEmT8036/lkw4fl/HkrI20db2yYM
         9h5LnN/TnCBBdEle1ecZn6DXKSiDFYZxeaBJZJZPJiox9NMV09OlMY0i8gJhB3FF1d0K
         SGCSF2AkWFkiqnhxElEI58ZWFuvIte8fpWUuoPnbjMt1+XfTyCq6MJfktJw+XfoklaHc
         Dj1iRkkLnAJaUdGgJ8CMP6XZsnz4YxPnCAVMHC0Bsrldp/j52kaodTiguVGN6TuvuBYF
         dZ6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126616; x=1797731416;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0dlGtTTHWXYOfTaT3kFBQLh8E7lCNdFYYEAfNE9xxeY=;
        b=y3SR/m4orzzfYiPrjyzP0zICrbUkxUvYWzhNcI0snEl7Zk1p0LDm5fv5noyfNlpV45
         tyFYtAQ0VeZTwGunI9J9WTAPZNa1aL8wYONADc4q80EzcItxh9+mwUF8VemVlUBmlXA+
         eldSs5uEsX8Uzt2FzPC5RCIs8UJ32gUAosQBvI2dr1w6NlN0X4LB4JNG64Nix950D4QV
         wvSr52YFQMlK323iLKEJyr0mMR5jabvJo1X23e458stUHmhYp7iCLtWqUz76owPO16nw
         W9V0woT/w2XDAJkQGPYhCHA2nZPmF8Kt6NSVqsM5x40G01kQ5lQeYL9pYrUBLUcdpVRb
         mGDw==
X-Forwarded-Encrypted: i=1; AL+hErHleUGrmU7MlLRKIRfFiGGI6lhhdpDmw3KaLGqeQqA7jK5R58WFtNXEAocoZoQ6EfBq2hWx0g1FymKSgrM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFXcZmbHUbwGSTsv02Kua6Aw58hVccflp71jTIkX8VtRf5CUXs7
	6IDS1k6/RG3TYagusnyCuto2xkyw4NfFY5IkkR8D1tPqUel345ZK253R
X-Gm-Gg: AZFdTZcEdqSH5zITRka2eSNXq4f3vvAZ8F6Nqe0G3T2LzcfJYxk78XkfZOuezWwBhpO
	2zac2YP/GFF6NL2dbxXxzjPFjxV8tC6fgA92/79G5+MGsUUU4NM/xuGTwzX4WB4zQHbV+/v50zO
	h6k5fjR2rj3pG+GY+ZIgkZiRWARJxxowhl0ipHThPBMXE1lNxcuF1Ld27E6AVfxJmxHdvgsnUQT
	embK1jXsliq8AE012s3lj/R9zcDW2JxDHbNUZ8JrrD7QQPCOXCUBBFTj7qRjr+Prk8qWFjhCFu4
	BnNnqSiMLSJGeUTGz4pmbTol6z6E+tKUVaCxTVrEEhP6QFo+FklIliAG5v/1gGPrqYj1s2DFVA/
	OYdwUdMYdmEcJX0EdFP4WJTaf7J633U7BtBb/RrEJ4Tz1Yw6pdW0bf3dEi6/uepxudVd3M6TYOz
	AvMqsrL7QJAS+tcbT4hH2u9rN+dx2NAPypf8z/4YE33yJoZDKHvkQDt6rtFG/2F3GANFprjfUHL
	SiJCDXir0eqAlvQfm6b91Loba3sIbNQxpV8qu6oXuF7xT3BMXvKx8/Gab/Ucw5O23ssUQ/oiexz
	GEmGcih+pXgM0LM78x4/rdabUaA=
X-Received: by 2002:a05:7300:730c:b0:386:b894:f6dc with SMTP id 5a478bee46e88-389f61e47c8mr3726278eec.2.1797126616424;
        Sat, 12 Dec 2026 17:50:16 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ab3f0sm12141704eec.11.2026.12.12.17.50.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:50:15 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Muchun Song <songmuchun@bytedance.com>, Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>, David Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>, "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Muchun Song <songmuchun@bytedance.com>, Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH v2 2/7] mm/sparse-vmemmap: align page-table helpers with core MM
In-Reply-To: <20261205032627.4745-3-songmuchun@bytedance.com>
Date: Sun, 13 Dec 2026 07:19:19 +0530
Message-ID: <33s2uezk.ritesh.list@gmail.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com> <20261205032627.4745-3-songmuchun@bytedance.com>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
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

Muchun Song <songmuchun@bytedance.com> writes:

> Core MM page-table allocators take a parent entry and address and return
> the next-level entry. The sparse-vmemmap helpers instead return the entry
> they just populated, leaving the following helper to derive the next
> level.
>
> Make each intermediate helper take the entry it populates and return the
> next-level entry, matching the core MM convention. No functional change
> is intended.
>
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>
> ---
> v2:
> - Collect Reviewed-by from Lance Yang and Chris Down
> - Collect Tested-by from Chris Down
> ---
>  mm/sparse-vmemmap.c | 80 +++++++++++++++++++++------------------------
>  1 file changed, 37 insertions(+), 43 deletions(-)

LGTM. feel free to add:
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>


