Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 912B1606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 08:09:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=M8s1TdFg
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jntBK5xSKz2yjg;
	Mon, 14 Dec 2026 19:09:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797235769;
	cv=none; b=VNKsAQfFCDQeD6EK/hni7UwYxY+flu63Ndij4mRy5Ca6JS8PJm36MYqkvkWDtoNfG28UU9gw9TRTXmO5xUtwTI1PJyaYM5hJEG0aMXEr7coCWpUXvOizYA/PfSXKNg1h0S2DIEqYk30JUjY8tfQJAcsY5ta3XAw9aP5hpOXTghVY503VSd08u2FFNnXKoHd8AvY3W27zSbUghcaLRVaq+Rkhwa1ATD0y/n/p8uOPZkr2vZEaAL/N9tiNUjm6Orwo5AikmBWuJoCFk8OjhLTPs4pZWgOxB6ZmKht55t5MWBIkwf3L1CCNQ8V+NHizJvAinfEWpt0eWfo4DSDlxdWFXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797235769; c=relaxed/relaxed;
	bh=cEycWJHGM5h1+AbEq9jnEsx/Wm9pOr6ABBTpRp9KK6c=;
	h=Message-ID:Date:MIME-Version:Subject:To:References:From:
	 In-Reply-To:Content-Type; b=DIVdmunfns8MMyJMichjaZgmPJ7qvUhsgdoM8kkqpnrYw90GqX1UhLnig21Sfj+Ca/xuV0rWZWvxY7uL+bKWHaUAhzdEFo4UZewooBxfQ/Ni2KSI/4Xl1aIlQcnUm9zcKZQH/kgyEhabs82EL+HtKSnIR5/mLxCbkWTc3iwmO3L3hJMArmaSUnrhEXSxWOeULX6+I3Rvg0bWNWeCsaU1+qCWjb7Bbr/OYzsnWmnNTTaL8V/mdKkyT1gdNjcwN9psVqACtY47pKJi0dSq2oocmmTm822AjdMrWoA4MfWkLGz8PC2r5mBrGkFW05+trVur5of9aIO8mLkah6S/d42XjA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com; dkim=pass (1024-bit key; unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=M8s1TdFg; dkim-atps=neutral; spf=pass (client-ip=113.46.200.217; helo=canpmsgout02.his.huawei.com; envelope-from=ruanjinjie@huawei.com; receiver=lists.ozlabs.org) smtp.mailfrom=huawei.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=M8s1TdFg;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=huawei.com (client-ip=113.46.200.217; helo=canpmsgout02.his.huawei.com; envelope-from=ruanjinjie@huawei.com; receiver=lists.ozlabs.org)
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jntBH32N3z2yMn
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 19:09:24 +1100 (AEDT)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=cEycWJHGM5h1+AbEq9jnEsx/Wm9pOr6ABBTpRp9KK6c=;
	b=M8s1TdFggjMZc193ORUDplgcN656YRk3/tPUc7eBELdf5sk9QNdr20SgXQ+fWf7aDxcDRH/cG
	r76QEYvB6bkBadD4g0+mtRXC+FTfMOwdApFDPgIvpvE1LgvskzoJvRl84kjvyauR9giOx9UKOSO
	ld2o9PXcyRvHdG/tLfzIyXw=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jnt8D1KNMzcb1P;
	Mon, 14 Dec 2026 16:07:40 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 88EC840561;
	Mon, 14 Dec 2026 16:09:20 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 16:09:18 +0800
Message-ID: <64e70439-d79b-4105-8bb2-2d1d909c302c@huawei.com>
Date: Mon, 14 Dec 2026 16:09:17 +0800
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
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 07/11] powerpc: kexec_file: Use the common segment
 helpers
To: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<chenhuacai@kernel.org>, <kernel@xen0n.name>, <maddy@linux.ibm.com>,
	<mpe@ellerman.id.au>, <npiggin@gmail.com>, <chleroy@kernel.org>,
	<ritesh.list@gmail.com>, <sshegde@linux.ibm.com>, <pjw@kernel.org>,
	<palmer@dabbelt.com>, <aou@eecs.berkeley.edu>, <alex@ghiti.fr>,
	<tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <hpa@zytor.com>, <robh@kernel.org>,
	<saravanak@kernel.org>, <akpm@linux-foundation.org>, <baoquan.he@linux.dev>,
	<rppt@kernel.org>, <pasha.tatashin@soleen.com>, <pratyush@kernel.org>,
	<ben@cressey.dev>, <leitao@debian.org>, <mpilaniy@redhat.com>,
	<yeoreum.yun@arm.com>, <coiby.xu@gmail.com>, <Yeking@Red54.com>,
	<prudo@redhat.com>, <bradley.morgan@linux.dev>, <sourabhjain@linux.ibm.com>,
	<blum@kernel.org>, <hbathini@linux.ibm.com>, <qirui.001@bytedance.com>,
	<hui.wang@canonical.com>, <sohammetha01@gmail.com>, <guoren@kernel.org>,
	<gaohan@iscas.ac.cn>, <ionut.nechita@windriver.com>,
	<vishal.l.verma@intel.com>, <seanjc@google.com>, <ardb@kernel.org>,
	<arnd@arndb.de>, <tzimmermann@suse.de>, <kas@kernel.org>,
	<rick.p.edgecombe@intel.com>, <mhklinux@outlook.com>, <piliu@redhat.com>,
	<shradhagupta@linux.microsoft.com>, <thuth@redhat.com>,
	<ebiggers@kernel.org>, <me@linux.beauty>, <mclapinski@google.com>,
	<graf@amazon.com>, <tangyouling@kylinos.cn>, <x86@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <loongarch@lists.linux.dev>,
	<linuxppc-dev@lists.ozlabs.org>, <linux-riscv@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<kexec@lists.infradead.org>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-8-ruanjinjie@huawei.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261127100925.3019877-8-ruanjinjie@huawei.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Madhavan, Michael, Sourabh,

Do you agree with this rework? As Mike pointed out, your acked-by and
reviewed-by are very much needed.

Thanks,
Jinjie

在 2026/11/27 18:09, Jinjie Ruan 写道:
> load_elfcorehdr_segment() builds the elf core header from the powerpc
> crash memory ranges and places it as a segment.  The header needs
> powerpc specific post processing, so keep building it here, but use
> kexec_add_elf_core_header() to place it.
> 
> elf64_load() also loads the initrd by hand, use kexec_add_initrd()
> for it.
> 
> Cc: Michael Ellerman <mpe@ellerman.id.au>
> Cc: Nicholas Piggin <npiggin@gmail.com>
> Cc: Christophe Leroy <chleroy@kernel.org>
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Baoquan He <baoquan.he@linux.dev>
> Cc: Mike Rapoport <rppt@kernel.org>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
>  arch/powerpc/kexec/elf_64.c       |  9 ++-------
>  arch/powerpc/kexec/file_load_64.c | 14 ++++----------
>  2 files changed, 6 insertions(+), 17 deletions(-)
> 
> diff --git a/arch/powerpc/kexec/elf_64.c b/arch/powerpc/kexec/elf_64.c
> index d9a466cd602e..1ef444494641 100644
> --- a/arch/powerpc/kexec/elf_64.c
> +++ b/arch/powerpc/kexec/elf_64.c
> @@ -96,18 +96,13 @@ static void *elf64_load(struct kimage *image, char *kernel_buf,
>  
>  	kexec_dprintk("Command line: %s", cmdline ? cmdline : "");
>  
> -	if (initrd != NULL) {
> -		kbuf.buffer = initrd;
> -		kbuf.bufsz = kbuf.memsz = initrd_len;
> +	if (initrd) {
>  		kbuf.buf_align = PAGE_SIZE;
>  		kbuf.top_down = false;
> -		kbuf.mem = KEXEC_BUF_MEM_UNKNOWN;
> -		ret = kexec_add_buffer(&kbuf);
> +		ret = kexec_add_initrd(image, &kbuf);
>  		if (ret)
>  			goto out;
>  		initrd_load_addr = kbuf.mem;
> -
> -		kexec_dprintk("Loaded initrd at 0x%lx\n", initrd_load_addr);
>  	}
>  
>  	ret = get_reserved_memory_ranges(&rmem);
> diff --git a/arch/powerpc/kexec/file_load_64.c b/arch/powerpc/kexec/file_load_64.c
> index 0cf03cee35a7..77652db7d1ca 100644
> --- a/arch/powerpc/kexec/file_load_64.c
> +++ b/arch/powerpc/kexec/file_load_64.c
> @@ -416,9 +416,8 @@ static int load_elfcorehdr_segment(struct kimage *image, struct kexec_buf *kbuf)
>  	/* Fix the offset for backup region in the ELF header */
>  	sync_backup_region_phdr(image, headers, false);
>  
> -	kbuf->buffer = headers;
> -	kbuf->mem = KEXEC_BUF_MEM_UNKNOWN;
> -	kbuf->bufsz = headers_sz;
> +	image->elf_headers = headers;
> +	image->elf_headers_sz = headers_sz;
>  
>  	/*
>  	 * Account for extra space required to accommodate additional memory
> @@ -427,13 +426,9 @@ static int load_elfcorehdr_segment(struct kimage *image, struct kexec_buf *kbuf)
>  	kbuf->memsz = headers_sz + kdump_extra_elfcorehdr_size(cmem);
>  	kbuf->top_down = false;
>  
> -	ret = kexec_add_buffer(kbuf);
> -	if (ret) {
> -		vfree(headers);
> +	ret = kexec_add_elf_core_header(image, kbuf);
> +	if (ret)
>  		goto out;
> -	}
> -
> -	image->elf_load_addr = kbuf->mem;
>  
>  	/*
>  	 * If CONFIG_CRASH_HOTPLUG is enabled, the elfcorehdr kexec segment
> @@ -442,7 +437,6 @@ static int load_elfcorehdr_segment(struct kimage *image, struct kexec_buf *kbuf)
>  	 * memory in the FDT prepared for kdump.
>  	 */
>  	image->elf_headers_sz = kbuf->memsz;
> -	image->elf_headers = headers;
>  out:
>  	kfree(cmem);
>  	return ret;


