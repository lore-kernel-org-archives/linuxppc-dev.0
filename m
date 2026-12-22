Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA70606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 16:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LRwjXVcq
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jv1702cF0z2ybQ;
	Wed, 23 Dec 2026 03:39:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::832" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797957564;
	cv=pass; b=aFtUJHD6N7Lc81k4SWwarvzT96TdREFTQG9DtcHfdtkoVAqwSr77HTjfdEyuaTzQffgDvphq8gcvdFEG6tHi8sCuzZnoSs77Fk9nH2ioz5dqkn1ZqAf2+OHVR6L+/GeWwW/3lsr6HS7XgAo2yjrBOpLoTz/NBL1NnPaGBeFISiZ08VnJcJs90grwGHsyi62eTe0tl3jNa7wcgZP+vZDl+AgWAhT62/3M5J9w9Mvhts5Ph1uNBcdyku+9UKJ4gORWxuMMmwy3i+8aSdgHjoMjDbBy5B3NnWJBraYFVE2IDkFBNszI8dvArgOdNeN/WYRhWYN0Fhs6KJuA2Wl0yiXeNA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797957564; c=relaxed/relaxed;
	bh=qdpJBCKbhE5n6lMVG8/Uta1Kme/MVE1lEA/n9PqdAW0=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=HTFWXAukRbL3yEyCRNLF0zvLSn8E59ZRH1q73MUW5fI/SzzNx0pkKYPNBaGEmi9hsDAr8MqZqj2FF8hP8AxpPXk4jD0vWSrEmOatpsXRxEhxzYmlOygbgL3ydyaK142bP7enOfN2SUoZcM5h0a1ywRjNWfF89NNB56bUV2JfCbL2UFweE3iwDtCVtY6LvZip0OM7DpsP2/3IUOuyCkbGQm8KvL3jDgXYoErI4P2HIinvtFwoDhXIjRTMaeKiWjWmbQj4rCXdzGJCiqZCs0YcBZYDUpWGgm+xKywkVhVO+7Drh5nE0bYHg082x7bDE1gUUcaRm8ymchMJ5HmI0grMmA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LRwjXVcq; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::832; helo=mail-qt1-x832.google.com; envelope-from=surenb@google.com; receiver=lists.ozlabs.org) smtp.mailfrom=google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LRwjXVcq;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=google.com (client-ip=2607:f8b0:4864:20::832; helo=mail-qt1-x832.google.com; envelope-from=surenb@google.com; receiver=lists.ozlabs.org)
Received: from mail-qt1-x832.google.com (mail-qt1-x832.google.com [IPv6:2607:f8b0:4864:20::832])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jv16y65pwz2yS0
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 03:39:22 +1100 (AEDT)
Received: by mail-qt1-x832.google.com with SMTP id d75a77b69052e-5607b499302so336201cf.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 08:39:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797957559; cv=none;
        d=google.com; s=arc-20260327;
        b=hXH1fO0k13irC1ZyvBTVSlngau37Sqg5ycp4yZ+lBXw/DLhSA41qiM1Y5sYl4AJHa+
         /kPKlQSJK9LCauo1t1zthEb8FL2kCCo8UrEmSeB2MrUopXLSS8AwfagjNJqQrAtkhQIO
         g30m+mGbzngYUmiuHnMnX/utkNPUpgTqN5N/KkwxCb+d9SEyuVK5wIee3Mc+TyxAq9SX
         6Ail9g0zIImd9QDgU798s8cWa4e2M6sKtEut8YrSO1WouI5f880WPuD661JVhLKz4QDW
         SdqDSBPZ3SlI5Rbezzj8RHNmIxO6DwRaUhPrs9A4U5RX+inyVxYrfyXJ30ZQj6CdXu5s
         l1BQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qdpJBCKbhE5n6lMVG8/Uta1Kme/MVE1lEA/n9PqdAW0=;
        fh=o2f1pK5LG/EP/3s1zbt9Ndvd+5k0E5vTaByYKAVziVE=;
        b=LDxRhe7YQsMeYLdhKeLoAHo11urViFXiUAixbORkvgxQ9h+yowOJLAWhPjdo/91P2A
         KOd8nbTKpj7vPPYfjv51yGLx9gakqF9t3zlULG1MLFJBGmvUyuJQqjxfY/0S9RXkddVj
         fmqsr8a5o2+4uXqEtziNiGAUNxI0zVEXGuDl6QuZRPZX8xUlFQ56ZeL2mYLLhsy38eh/
         oKSQB8yTsavHNJUsD0bEXZu7SHqLug5Nw566Tk7zuIvJmtezMI6VeY0Obnve3m8HUa1i
         tryxSFM8tg25R89RnNhJWDmRZG8xHXAlzMvFeX1o9M/Mi5q0VXvhTwQrEY6MtMGQDvz5
         6jYg==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797957559; x=1798562359; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qdpJBCKbhE5n6lMVG8/Uta1Kme/MVE1lEA/n9PqdAW0=;
        b=LRwjXVcqBh39rGLymaLXIm05Ib0Z9vz7rcqm/FIZlJI649KrxC9wlZvauakoc5M1eN
         W27pVbsyeIP0ykFaPx2VBs9oWAFawMRyzjVA0o/MFRca12luXn00YBZmBWCNn7RljTJz
         Ar10LGR4tiJJjqx2vVUT6Dc1w21b+1ypNdCRppzbvIxxLHXoxT2KG0ctVvRxGPalzX5t
         GnLTQt3A7WdLgrqCflkpL+DFpnp1XbMAt82Q2yPYS+pBwgZnkrYvfkiAVDNUPAirmiRp
         /sqNLZggYRhZfoTg1D6v/XG/L0mv2qqMWSA5DdcuaIFPRr+kHMaORTkDuF9+owfPY575
         BwGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797957559; x=1798562359;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qdpJBCKbhE5n6lMVG8/Uta1Kme/MVE1lEA/n9PqdAW0=;
        b=w9bJVvUkA2XSLHRn7rsqqwEFTJNsHC9SzPlsH7wufnH3tjRcWKVbY881yNC7G0uWL4
         KXx4KJ/uVdLqRjrXQqTnziA2K7kn9PHH/ml0W/ENwJsXvG9PYfbh7udXuDkwNUYX8Iqw
         fw02a9pf9ET7brNUCpXRgGW3I1lEAsR2UAQkQRhWjHfQdze9vuV3Xm9LOKmWByvHceCM
         NEzh1DLrJkcWf2dG1M1w4gSZfRv7xGDUwQnF2qmooRJbTi8P9Cs7phdPMNg4qlLNS2X2
         v0M9+bslNvW1uQNdMKTRlvyUUmb5sc00TGPc3RsSamuZjzCXUrtCaSDlh5fEVdmVjFLs
         3Osg==
X-Forwarded-Encrypted: i=1; AL+hErEBLCtZ4ngSl7xIsI+CcZSvyd4HY3HFYDwv3HoRvM5n+oD5QGslMwr9qMlX7IrmSbUfnjY39H2zYF3N6T4=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEXsq6lAOUPjl+vltEFj4XCC9NzCYViUL/fzLr12lCFuR+5G1I3
	cNTqucRVE7NAzB/Bj+7j+/K9okNj1/z0m78c9/75EWM+HQLSn7N9w5WUqiHGF4v56IQSm3o8hC2
	FX9qUMWz4+xlfso+uHtRRPr3htEJmqHQrF7Iaxio/
X-Gm-Gg: AZFdTZfqM9RIWwasjC3AmR9sQ9l5h5PrV1tXFPI34NiWvttvW219iCpOzpmhJJ49TFC
	SY5AHKHtB9wmmG+JRZkg5edUcNUkUPXIMq9sJNbQWq05VlinFEER8lrwtCpWwyEiKEw4MERH9OZ
	enIVdSiZk03aRnrdxYNu+WCU2gZUpUV6/6pVf+H5lnODiQmMxuhcFLxXK6oAh0Gqfp/JJlnSgX3
	/C/O1cZJxwltTbRBw7LgGpEnDnzFUITlvpqhoI71f0PvICRbwNCxeJ5FfXhUNdvbvmpmiYfz88N
	edyWf2XkzuoLIbuAg0/OL0qHGUvnVIj1n2hTH1x8zhgSSjBXiAe6MvyJm1ZevC/KGug0HrOeSVx
	8buPXn0BbJo+oEwIH8Ufw+ywq8TIrrxlood4QDdNT4jTjGq275HlTdD3qMHcJtCGTGKBwqVhsha
	FvnhzLHgeYeegmLQ3VlVbDabI7kAC2HyDIgD+hWmxz0e20x13w
X-Received: by 2002:a05:622a:4d92:b0:560:776f:d7d0 with SMTP id
 d75a77b69052e-5608e4a4b8fmr9279171cf.15.1797957558342; Tue, 22 Dec 2026
 08:39:18 -0800 (PST)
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
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org> <CAGsJ_4ykLggjWf-+a1tjJG15DrTk2tVSS41n5+5YVCDpyo6TVA@mail.gmail.com>
In-Reply-To: <CAGsJ_4ykLggjWf-+a1tjJG15DrTk2tVSS41n5+5YVCDpyo6TVA@mail.gmail.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 22 Dec 2026 08:39:07 -0800
X-Gm-Features: Aa3M54rItTDv9k3JIBCtcTnokOzOc7nEk9SQtyM3nRI-8lFTpNKwin1EeV4MaoI
Message-ID: <CAJuCfpHMPg7Uga5tmJQTfHkGVVCH7-K0GhcE3g6NFh-7WY8i6A@mail.gmail.com>
Subject: Re: [PATCH 15/28] mm/huge_memory: deposit page table before mapping
 the PMD in UFFDIO_MOVE
To: Barry Song <baohua@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Balbir Singh <balbirs@nvidia.com>, 
	Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>, 
	Xiaokai Ran <ran.xiaokai@zte.com.cn>, Oscar Salvador <osalvador@suse.de>, 
	Dan Williams <djbw@kernel.org>, Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Naman Jain <namjain@linux.microsoft.com>, Michael Kelley <mhklinux@outlook.com>, 
	Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Anshuman Khandual <anshuman.khandual@arm.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, Jens Axboe <axboe@kernel.dk>, 
	David Howells <dhowells@redhat.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
	Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
	Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, Mel Gorman <mgorman@suse.de>, 
	David Rientjes <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	Wei Yang <richard.weiyang@gmail.com>, linux-fsdevel@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 9:11=E2=80=AFPM Barry Song <baohua@kernel.org> wrot=
e:
>
> On Thu, Dec 17, 2026 at 4:07=E2=80=AFAM David Hildenbrand (Arm)
> <david@kernel.org> wrote:
> >
> > When mapping a THP through a PMD, we must deposit the page table before
> > setting the PMD. On ppc64 with the hash MMU, the lockless hash fault
> > handler relies on that, as it will use the deposited page table once it
> > walks the PMD. Note that ppc64 has proper memory barriers in place to
> > make this work correctly.
> >
> > However, move_pages_huge_pmd() sets the destination PMD before
> > depositing the page table. Consequently, a concurrent hash fault can
> > dereference a NULL page table. An unprivileged user can trigger this
> > through UFFDIO_MOVE.
>
> It would be nice to include the oops message here, if available.
> Perhaps Gregory has one? Either way, it's not essential.
>
> >
> > Let's fix it by depositing the page table before setting the destinatio=
n
> > PMD, like move_huge_pmd() does.
> >
> > This has medium urgency: it can crash the kernel, but only on ppc64 wit=
h
> > the hash MMU and 64K pages.
> >
> > Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> > ---
>
> Thanks for the fix!
>
> Reviewed-by: Barry Song <baohua@kernel.org>

Thanks for the fix, David!

Reviewed-by: Suren Baghdasaryan <surenb@google.com>

