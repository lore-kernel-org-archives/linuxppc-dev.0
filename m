Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC24606A322
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 21:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=KgazlE9L
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfrj95dSWz3bf8;
	Thu, 03 Dec 2026 08:38:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796247501;
	cv=none; b=eHF3EaMKecWZYxk+1+pEKFz9w9CQVJbiDpPTCuYTm7AYhx87fVc3FH/7o5h2xVt7I3XSsz3kJJS8ipLH1JBC8OtAddIw+wFITTvEZ+bic7XN13HJ469qNrhWUzlDmWw4KSJvLxlwUGWV5l06GjvO2nFZH6zLL0fpmN5BeYI1ZtbLVfLGWUAvXhT+vnLDbSkw0pRNovUdUo+tsvBVKguHmtNVldP3H+5o0mlPOUO2EUBAU6Wp9+9wSpV4WaA5a7xdeHVnoal+r/rJ5ivq5wOKpm4zHfM5NLW2t7BSUMv5H2VJ8v9ZxFEij1W011g2lAH+GLH32nUO7qqy7amaVh8b+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796247501; c=relaxed/relaxed;
	bh=Dc7j5hvR/J/lYyh0+k/jPQI/TWXVDXN9cLuCDYv6G2I=;
	h=Date:From:To:Cc:Subject:Message-Id:In-Reply-To:References:
	 Mime-Version:Content-Type; b=G0ZnSkISyK3uZ+R66sntNULztd6/W7l6CjXhz4vzyWQjHUvcX5Di16P3IA6itYNycJepc6oTQ2ujLatKDKEorBcRNYpd88r6OByaLI4oNGpKa75FsN3QNhewpCfIiqffMhX7XGEvidFIPn/o25tKyv/kAwghAqB6yVDqFIO/NlQ1RqFrkFoDlg3ptSJCqyqNAuhufyTYHYf6r19MpOKQpGcLmlZGj/8La24DfzngO4WA4t4OLwYNyChdnWfpEtikkyl7E0hUmP8DBJDnAfW5oCqKlMfJV+RqkhxrakC+PVUe6cA7o413Lo+cXOr5AjTnPygiTpKDtTL6rPnhw5aRDA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org; dkim=pass (1024-bit key; unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=KgazlE9L; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=akpm@linux-foundation.org; receiver=lists.ozlabs.org) smtp.mailfrom=linux-foundation.org
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=KgazlE9L;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux-foundation.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=akpm@linux-foundation.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfrj7538hz3bf4
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 08:38:18 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8FD3541461;
	Wed,  2 Dec 2026 21:38:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB4121F000C1;
	Wed,  2 Dec 2026 21:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796247496;
	bh=Dc7j5hvR/J/lYyh0+k/jPQI/TWXVDXN9cLuCDYv6G2I=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=KgazlE9LhSQc9usiy7fVa2wtOUvyAm8LDQEBG5oHivAXOtpimGLkB4reWC/Hv93+r
	 vga+gCk2+ysR1CAU4WtKtpI0fb0xRfpIc0iVXQ81hybIz/260csyUHImaImLjoEZ1+
	 fULA/a5PaOvn6Bt5ICzeWjx414wWbTHQmIRAreJw=
Date: Wed, 2 Dec 2026 13:38:15 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Wen Jiang <jiangwenxiaomi@gmail.com>
Cc: Barry Song <baohua@kernel.org>, "David Hildenbrand (Arm)"
 <david@kernel.org>, catalin.marinas@arm.com, will@kernel.org,
 urezki@gmail.com, linux-mm@kvack.org, dev.jain@arm.com,
 ryan.roberts@arm.com, anshuman.khandual@arm.com, rppt@kernel.org,
 leo.yan@arm.com, xueyuan.chen21@gmail.com, chleroy@kernel.org,
 maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
 ajd@linux.ibm.com, jiangwen6@xiaomi.com,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v12 09/10] mm/vmalloc: map contiguous pages in batches
 for vmap() if possible
Message-Id: <20261202133815.8e89255e321f272c2b2c4146@linux-foundation.org>
In-Reply-To: <CAHKocdEXb+UfSi7r+HAy+PJa+8ApmFjkK4f8f9Dh9fhYssiE4Q@mail.gmail.com>
References: <20261107134953.748622-1-jiangwenxiaomi@gmail.com>
	<20261107134953.748622-10-jiangwenxiaomi@gmail.com>
	<949c3260-6740-4dfd-9ab7-b50c3f471497@kernel.org>
	<CAHKocdEU6x7UKuQ7aSLLyFWAc=M65uDGYextPuRHwKYfk+VbyQ@mail.gmail.com>
	<cc385674-f679-44ff-9ade-de6f4d8094b5@kernel.org>
	<CAGsJ_4wuVMASQ=Ns2tsCj4O_Nq487+-MqV7b6AgEyxmxsUM9RA@mail.gmail.com>
	<CAHKocdEXb+UfSi7r+HAy+PJa+8ApmFjkK4f8f9Dh9fhYssiE4Q@mail.gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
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
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 18:23:00 +0800 Wen Jiang <jiangwenxiaomi@gmail.com> wrote:

> On Wed, 2 Dec 2026 at 17:45, Barry Song <baohua@kernel.org> wrote:
> >
> > On Wed, Dec 2, 2026 at 5:36 PM David Hildenbrand (Arm) <david@kernel.org> wrote:
> > [...]
> >
> > > >
> > > > Hi David,
> > > >
> > > > Thanks, the analysis is right. This patch sets VM_UNINITIALIZED on the
> > > > area until the mapping is complete, so show_busy_info() skips it the
> > > > same way vread_iter() does, and clear_vm_uninitialized_flag() orders
> > > > the stores to area->pages and area->nr_pages before the flag is
> > > > cleared. So this race is covered as well.
> > >
> > > Is this patch already upstream or could we still add Fixes and decide on stable?
> >
> > It's still in mm-new/mm-unstable, so I think it's perfectly fine to
> > add a Fixes tag?

On Wed, 2 Dec 2026 10:13:34 +0100 "David Hildenbrand (Arm)" <david@kernel.org> wrote:

> Apparently this thing here fixes an issue:
> 
> When CONFIG_PROC_FS and CONFIG_NUMA are enabled, a race between vmap()
> called with VM_MAP_PUT_PAGES and a concurrent /proc/vmallocinfo read can
> cause a NULL pointer dereference in show_numa_info():

/proc/vmallocinfo is mode 0400.

And I am told that the vmap(VM_MAP_PUT_PAGES) callsites are also
privileged:

- i915 GVT setup: Host administrator creates a virtual GPU; this
  calls shmem_pin_map().

- i915 selftests: Must be built and enabled through driver/module
  setup; normally administrator controlled.  These also call
  shmem_pin_map().

- I/O-iterator KUnit test: Runs at boot or module load when
  configured; administrator controlled.

> Yes, the tag would be
> 
> Fixes: b944afc9d64d ("mm: add a VM_MAP_PUT_PAGES flag for vmap")
> 
> David, do you think it should also have Cc: stable?

The patch needs some dental work to make it apply to mainline and given
the above I'd say we skip cc:stable?

