Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97ABE606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 09:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nzgwNFp0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfXc60bgyz2xPb;
	Wed, 02 Dec 2026 20:32:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::32a" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796203974;
	cv=pass; b=OECXCiu8D8L1Gvq/9mmaZJvcWFZMKGDhbjvOVbnOFhrsJ9aSAk0JkTianSubhIZRHtDM5aRHedhDEe0zyT6bvPgr4t/6ewgW5En/d4eokCzLsxExP+pxJsZX6WeIBhOcj3KQa8h7beZQZh1wyJjfh4bydMLYeLIGP7ZbpCt4OOHEFDDDUB5jiMl92RpMIKJA4bnDkfAoqG6SiWSuF9sscw5tNV4FThgtK6DBcvlxj6q1lPkO4kFVO77QP3DvjSySGElqxr3QGErVqRB6K3JrU7MUVNyVuAiC0wVnu1wdF1spVcYrcitBah1RRGJV/wCIrsZ7Zfrsvl4gNeBR7Bw2aA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796203974; c=relaxed/relaxed;
	bh=Xr0CDEk+v3vDvvS3q5/uZu8Pi8gKrSdiPxxNXswZMgU=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=Pfit1o7Tff+ZNhCB//YBYbE4piiKBPoSQKsPvfP6CiMBEufO4ZfZ0vSoWhCZ5KuutY+m033aWzL/fP9WNBqWpmz6nBs3tixyxCl1hXzGFI1wqPC4Q+j3IB987IiksU7uBOoN5U+tWPpBp10r4+xdJAgerLZ2B73t5tVC0g8vZFDFaxOMfXr8Jv+LuKzWIz3QeAqhL60DuRfN9LTyFhRif0U+on7ea9e5XCOH5Bbm+jLh0Jz97vXA/NK9DadQeJrMVN6yeiGGJRYFQ80++fgpN1rX37L6IT2jiFt5+uDBY0A3yPMeUTqmX6D3yrwSDGS8dOCZYHzhoebMF54XiloiHg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nzgwNFp0; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com; envelope-from=jiangwenxiaomi@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nzgwNFp0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com; envelope-from=jiangwenxiaomi@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com [IPv6:2a00:1450:4864:20::32a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfXc43Frmz2xLf
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 20:32:51 +1100 (AEDT)
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so65189585e9.3
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 01:32:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796203966; cv=none;
        d=google.com; s=arc-20260327;
        b=C+8BP4OU5T4q9On/ZD1nZ03HsSvCuwO6w43ColTaDfB9QULb8YZEDJTM1HR+gsI6jA
         +Sr7KSYHDZv0cHLwI6afPbbQmr8CX6UUyiNrVgUjfQypavTyyfUiQ9auBY/5Mi4lCKEw
         M8c7F0AgETpdcuaiIb2S6gWQMxpQP0/pRufiMMlMn0IYXu304dPlVrDmoT9wRhqC5qpI
         A4rzTgm4Bi7To9qRZt55MjI1lc6gXrcJcktUPAiV3h26qbwyH/ZcDVG3o35snfowiDOq
         S5SAI1851/sOUzH+Vb8X4l3MzoYQeQ2nAE3hYRRbD83GMV2GnZzLXYdaIG/0eEY/yOcf
         gfyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Xr0CDEk+v3vDvvS3q5/uZu8Pi8gKrSdiPxxNXswZMgU=;
        fh=dynQQAR8K3tUyyodhsM72P7C7VQrW90VG3X+xHZnWL0=;
        b=iCZy8B6yNP+1W06uXeXVNSp457NX12ermX3wzr6kRKNE/ABftES7Socne3sRyeH3pF
         TQZ7l88Vz56ScI/bwhn4hsgBjPD6oGSota/m3MQjHnDfdcgJsKMsrfTZoEx3BhSOT3qh
         TsNMnW1jwPhlo5qzBt94Xtj7EojRwzNJfGthwCc+NDD6EQcNKLvHySidGpVSY9uMr/fx
         BPacKh2BLaHgLnXxDe1QP9oilc4q2dy86pol4mFAiF9gi0O2c/qK00aKcmAiC7OvpIKJ
         UbYk4KfKU8w9O5untpL2K6ySjY0iqoJMJzQ9erbzzUEmhMk/vckzmNO8DX3Fpy6FJ9ie
         3TLQ==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796203966; x=1796808766; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xr0CDEk+v3vDvvS3q5/uZu8Pi8gKrSdiPxxNXswZMgU=;
        b=nzgwNFp0M2h3QvUJmRZzTPrviWppd+11rLXXZ/2EzYjt0Nm1wkizKfPYTMfZ3+4x2b
         J+5JvosCRmDz+SoGhd9P1UTTFZa+NiJdWhaYnRWj3/XkcIUDROD4yVH0iwrcsGgWF+YC
         piiJjHn0Pal6GX6n1wz7h9aYwmTgNY+kk4aZBJECQA1S2ndQTrUqVqh0vDzY8zOBULGK
         EiYxsc8E4mNBTZUtJ9caG8b2y2qjk//7OMV50HOf6vLnzIoYK8NK/wHUPcErxJDZu2lz
         90UPPY+shNPBJUApSS8ckLwg4TlryLRUToFRenjOfz/gIY4Jjc20vQw37V5PMNNODjcl
         kzLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203966; x=1796808766;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xr0CDEk+v3vDvvS3q5/uZu8Pi8gKrSdiPxxNXswZMgU=;
        b=Pud/RDWrxGwfTEfAw4UfXIF1Lg042LejjiqaeH/Yz/lU09cVc3gyj0ktwWLCrTdnuB
         aD4GHCa3MI4Smo+++Lwt8nrjEaP9FlP0GmOpmybY+ylh8M+sKVPKKEbhv522znoCoWVY
         tXvP8o6CtD4l4CndtOpKTo7vCLTWSGCBNk8weHQByQAsynyo4O4Ev2Hl4T2RQAr+ir9k
         p9AVCI5OvXF3zKd8WKTj3Cgc8Wf0bDEmVtzZwCTnHAv0muJvlS6ISU+Cu6YQ9TBslaMI
         +o/EYMBlm+OnaAc/bw+hhXwMOM8Duf8zXTU/taBaYiYYz/tT9FzpY4u3qw8VkxfoNksD
         as7w==
X-Forwarded-Encrypted: i=1; AL+hErF9O4cbCNwtOPn7sI48xpQAvQTOqeccIdeD1w4x5h1Xl+cruvZ9s9vee/Q9iTGagKWAM+BqhYcnB7b481M=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z92naDyV+ti26lUvYhW1KezNnp7Yrba6tEPzCxPmwyZwCkHqEzC
	KVRO2qz0fA7C2MzVWBS/uORn+G5a6/2YFUD/gvOd3iFrORJytE6JEEQlzDIjOPyAEaB51smwfj6
	d9AE8jiG9SxsA8tz/L6q5BEKGsD2HhxE=
X-Gm-Gg: AZFdTZepyJxuiiwnsseOR+2jVG8aefGG3Zei3e1IhGaNkUdDUkrwmnKDUUDg5GN4gZy
	5hIspiu7lNzzZwE58NcSj0x77UaHS1WMrpw0UFsgND1EBQ67i1qpe31LcBq4a7Jv+n5lBNJDe98
	KApepztzqpme913XN7cL7hWW27A+cZgf1Vrv7aH/WItVPP5gres+HqGYyYrg4X68+WkiR0vEhxD
	M3JvJ3a6Gi3aPclACJ1dMDpRD3uO+fgyCuqJtDzqO5F6/LcEnmdJ6P3zmoAfvwroczvw8ES/g6T
	hckO5BazPDfp7hu7xycOaMhFB4PLUrWGTH9DF1oREaSJquQ2Vlhufe8wTYxUxXP4+4o1RhphCKh
	uk3TNJd8s/Jl338LRkg5clTJx2g2rmFGutqPSw75ChHbWZlUAkVC+D26Bmlc=
X-Received: by 2002:a05:600c:c4a2:b0:4a3:59c9:a744 with SMTP id
 5b1f17b1804b1-4bb88807d87mr796008335e9.7.1796203966261; Wed, 02 Dec 2026
 01:32:46 -0800 (PST)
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
References: <20261107134953.748622-1-jiangwenxiaomi@gmail.com>
 <20261107134953.748622-10-jiangwenxiaomi@gmail.com> <949c3260-6740-4dfd-9ab7-b50c3f471497@kernel.org>
In-Reply-To: <949c3260-6740-4dfd-9ab7-b50c3f471497@kernel.org>
From: Wen Jiang <jiangwenxiaomi@gmail.com>
Date: Wed, 2 Dec 2026 17:32:35 +0800
X-Gm-Features: Aa3M54oYpvH9I9hCyRFUrr_iFPvS2VatmYkfmy1-pUd1sL6OBstrytuKA0jpZ-8
Message-ID: <CAHKocdEU6x7UKuQ7aSLLyFWAc=M65uDGYextPuRHwKYfk+VbyQ@mail.gmail.com>
Subject: Re: [PATCH v12 09/10] mm/vmalloc: map contiguous pages in batches for
 vmap() if possible
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: akpm@linux-foundation.org, catalin.marinas@arm.com, will@kernel.org, 
	urezki@gmail.com, linux-mm@kvack.org, baohua@kernel.org, dev.jain@arm.com, 
	ryan.roberts@arm.com, anshuman.khandual@arm.com, rppt@kernel.org, 
	leo.yan@arm.com, xueyuan.chen21@gmail.com, chleroy@kernel.org, 
	maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, ajd@linux.ibm.com, 
	jiangwen6@xiaomi.com, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 at 17:13, David Hildenbrand (Arm) <david@kernel.org> wro=
te:
>
> On 11/7/26 14:49, Wen Jiang wrote:
> > From: "Barry Song (Xiaomi)" <baohua@kernel.org>
> >
> > In many cases, the pages passed to vmap() may include high-order
> > pages. For example, the systemheap often allocates pages in descending
> > order: order 8, then 4, then 0. Currently, vmap() iterates over every
> > page individually=E2=80=94even pages inside a high-order block are hand=
led
> > one by one.
> >
> > This patch detects physically contiguous pages (regardless of whether
> > they are compound or non-compound) by scanning with
> > num_pages_contiguous(), and maps them as a single contiguous block
> > whenever possible. The mapping order is determined by taking the
> > minimum of the contiguous page count and the pfn alignment, allowing
> > graceful degradation when pfn alignment is less than the contiguous
> > range.
> >
> > Pages with the same page_shift are coalesced and mapped via
> > vmap_pages_range_noflush_walk() to avoid page table rewalk.
> >
> > As users typically allocate memory in descending orders (e.g.
> > 8 =E2=86=92 4 =E2=86=92 0), once an order-0 page is encountered, we sto=
p scanning
> > for contiguous pages since subsequent pages are likely order-0 as well.
> >
> > With large mappings, vmap_try_huge_pmd() may free an empty PTE table
> > left behind by an earlier vunmap() and install a PMD while vread_iter()
> > walks the same range without the mmap lock. Set VM_UNINITIALIZED on the
> > area until the mapping is complete, as __vmalloc_node_range_noprof()
> > already does, so that vread_iter() skips it.
> >
> > Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> > Co-developed-by: Dev Jain <dev.jain@arm.com>
> > Signed-off-by: Dev Jain <dev.jain@arm.com>
> > Signed-off-by: Wen Jiang <jiangwen6@xiaomi.com>
> > Tested-by: Xueyuan Chen <xueyuan.chen21@gmail.com>
> > Tested-by: Leo Yan <leo.yan@arm.com>
> > Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
> > ---
>
> Apparently this thing here fixes an issue:
>
> When CONFIG_PROC_FS and CONFIG_NUMA are enabled, a race between vmap()
> called with VM_MAP_PUT_PAGES and a concurrent /proc/vmallocinfo read can
> cause a NULL pointer dereference in show_numa_info():
> CPU 0                               CPU 1 (/proc/vmallocinfo)
> -----                               -------------------------
> vmap(..., VM_MAP_PUT_PAGES, ...)
>   area =3D get_vm_area_caller(...)
>     alloc_vmap_area()
>       // publishes va->vm into
>       // vn->busy.head without
>       // VM_UNINITIALIZED
>   vmap_pages_range_batched(...)
>   area->pages =3D pages;
>   area->nr_pages =3D count;
>                                     show_busy_info()
>                                       spin_lock(&vn->busy.lock);
>                                       // v->flags lacks VM_UNINITIALIZED
>                                       smp_rmb();
>                                       show_numa_info(m, v, counters)
>                                         for (i =3D 0; i < v->nr_pages; ..=
.)
>                                           v->pages[i] // NULL dereference
> In vmap(), get_vm_area_caller() allocates a zero-initialized vm_struct
> without setting VM_UNINITIALIZED in area->flags and links it into
> vn->busy.head via alloc_vmap_area(). When VM_MAP_PUT_PAGES is set, vmap()
> subsequently assigns area->pages and area->nr_pages without holding
> vn->busy.lock, without using VM_UNINITIALIZED and
> clear_vm_uninitialized_flag(), and without a write memory barrier orderin=
g
> the two stores. When show_busy_info() concurrently traverses vn->busy.hea=
d
> under vn->busy.lock, it sees VM_UNINITIALIZED clear on v->flags and invok=
es
> show_numa_info(). Because the stores to area->pages and area->nr_pages ar=
e
> unserialized and unordered, compiler or CPU reordering allows
> show_numa_info() to observe a non-zero v->nr_pages while v->pages is stil=
l
> NULL, crashing the kernel when dereferencing v->pages[i].
>
> --
> Cheers,
>
> David

Hi David,

Thanks, the analysis is right. This patch sets VM_UNINITIALIZED on the
area until the mapping is complete, so show_busy_info() skips it the
same way vread_iter() does, and clear_vm_uninitialized_flag() orders
the stores to area->pages and area->nr_pages before the flag is
cleared. So this race is covered as well.

Thanks,
Wen

