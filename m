Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83CD5606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 07:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=bXPGFLSD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnsxm0c0Nz2xmV;
	Mon, 14 Dec 2026 18:58:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=113.46.200.224
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797235116;
	cv=none; b=BK5dd9wSmUcDp1/6yN4f3nEWuAhHeAG5oLRl2E2T1kMvhAxSpsyNa9MMVX7H8GB4N/MhK/wb6egeNWBvug8qvmxcDNUqjoolAfUGPyritwMT7N/t5cWbB1btARnO0H8e+KqWN0F9bh0IZfUTqYh/sj3StRC3SMflKvlm+r6cCtb6dSXKmwLYtm88OlbO0psCLj2sO9yZIar5orvuCsexZQTHv+hco3ozTdGmuVIh9Gi0YDRLRV5BPvDqJecO8g8oT37SfZrRvpWWGBZ1kTHUxT6IYiGMXrh7o+jedKMrhun2Cya40DzQE1lUOpiBVdqzot12pzfj6FpIDEfI7wZnQw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797235116; c=relaxed/relaxed;
	bh=+UDmAN3ScUom9UT78wdzc8yq5WCBPa2CnImIEtL302g=;
	h=Message-ID:Date:MIME-Version:Subject:To:References:From:
	 In-Reply-To:Content-Type; b=Vzt9OeRlG95+CJSK2lOx21a1+Yba0hoe6hfp6hny+SK90XLhy3mw5UeXeDJdljehTDZmypfOHB/tOV6Xi5xUu8Bdh2QeT4rfOqbOFwlrdPC0X2VGxtOU3WSyIzG8jKU2hxeZN8fM+LIk7MKCwlRV9MVjsi03R6X5SqJMqdyoiFcVYSlU7KmmiaP/yoMzxxW4zSuikGchjN8oiygcTTzH2GdxSMl5GWl1o5jqK7UNL2xzjXmwHHJwt//LsmHGv/D4uHx8Tqb4+zKC5eCO1mCVR5Fu65QG4yWj8hvDlHOPhuzpT8riVECOv7KQr0O+6pQAu9As0Bz9mhSR6GHzgvoiCA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com; dkim=pass (1024-bit key; unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=bXPGFLSD; dkim-atps=neutral; spf=pass (client-ip=113.46.200.224; helo=canpmsgout09.his.huawei.com; envelope-from=ruanjinjie@huawei.com; receiver=lists.ozlabs.org) smtp.mailfrom=huawei.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=bXPGFLSD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=huawei.com (client-ip=113.46.200.224; helo=canpmsgout09.his.huawei.com; envelope-from=ruanjinjie@huawei.com; receiver=lists.ozlabs.org)
Received: from canpmsgout09.his.huawei.com (canpmsgout09.his.huawei.com [113.46.200.224])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnsxj0vv5z2xQD
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 18:58:30 +1100 (AEDT)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=+UDmAN3ScUom9UT78wdzc8yq5WCBPa2CnImIEtL302g=;
	b=bXPGFLSDvEXeQ4kQV9e7z9uC0l40zrncMeOtu53/zZGYekRSLhMdg/0iigjApROA70E5tN1zv
	8Pt3TRfFCVKhgr1n9qQwbk/HcQRnadVnjV+QwDLooSWl4oDXXTYNtUpDGqTXsLqDuefOk4/p395
	VdWfZmNEBxpiX2JGittv2sM=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jnsvY62Ycz1cynV;
	Mon, 14 Dec 2026 15:56:41 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 4B51040563;
	Mon, 14 Dec 2026 15:58:19 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 15:58:16 +0800
Message-ID: <c66454ea-9572-4dcd-8394-9750f1c6fcc2@huawei.com>
Date: Mon, 14 Dec 2026 15:58:16 +0800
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
Subject: Re: [PATCH v9 03/11] arm64: kexec_file: Load the other segments with
 common helpers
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
 <20261127100925.3019877-4-ruanjinjie@huawei.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261127100925.3019877-4-ruanjinjie@huawei.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Catalin, Breno,

Do you agree with this refactoring direction? As Mike pointed out, your
acked-by and reviewed-by are very much needed.

Thanks,
Jinjie

在 2026/11/27 18:09, Jinjie Ruan 写道:
> Use the common segment helpers to load the elf core header, the initrd
> and the DTB instead of open coding them.  The initrd and the command line
> come from the image.
> 
> Cc: Catalin Marinas <catalin.marinas@arm.com>
> Cc: Will Deacon <will@kernel.org>
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Baoquan He <baoquan.he@linux.dev>
> Cc: Mike Rapoport <rppt@kernel.org>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
>  arch/arm64/include/asm/kexec.h         |  4 +-
>  arch/arm64/kernel/kexec_image.c        |  3 +-
>  arch/arm64/kernel/machine_kexec_file.c | 81 ++++++--------------------
>  3 files changed, 20 insertions(+), 68 deletions(-)
> 
> diff --git a/arch/arm64/include/asm/kexec.h b/arch/arm64/include/asm/kexec.h
> index 0be042ec22c1..f844fb5fe3ef 100644
> --- a/arch/arm64/include/asm/kexec.h
> +++ b/arch/arm64/include/asm/kexec.h
> @@ -127,9 +127,7 @@ int arch_kimage_file_post_load_cleanup(struct kimage *image);
>  #define arch_kimage_file_post_load_cleanup arch_kimage_file_post_load_cleanup
>  
>  extern int load_other_segments(struct kimage *image,
> -		unsigned long kernel_load_addr, unsigned long kernel_size,
> -		char *initrd, unsigned long initrd_len,
> -		char *cmdline);
> +		unsigned long kernel_load_addr, unsigned long kernel_size);
>  #endif
>  
>  #endif /* __ASSEMBLER__ */
> diff --git a/arch/arm64/kernel/kexec_image.c b/arch/arm64/kernel/kexec_image.c
> index f4ad22447259..a2a7c283b331 100644
> --- a/arch/arm64/kernel/kexec_image.c
> +++ b/arch/arm64/kernel/kexec_image.c
> @@ -104,8 +104,7 @@ static void *image_load(struct kimage *image,
>  		/* Try to load additional data */
>  		kernel_segment = &image->segment[kernel_segment_number];
>  		ret = load_other_segments(image, kernel_segment->mem,
> -					  kernel_segment->memsz, initrd,
> -					  initrd_len, cmdline);
> +					  kernel_segment->memsz);
>  		if (!ret)
>  			break;
>  
> diff --git a/arch/arm64/kernel/machine_kexec_file.c b/arch/arm64/kernel/machine_kexec_file.c
> index 097ee397e949..dff2cd613f87 100644
> --- a/arch/arm64/kernel/machine_kexec_file.c
> +++ b/arch/arm64/kernel/machine_kexec_file.c
> @@ -68,54 +68,33 @@ int arch_crash_populate_cmem(struct crash_mem *cmem)
>   * valid locations, this function will undo changes to the image and return non
>   * zero.
>   */
> -int load_other_segments(struct kimage *image,
> -			unsigned long kernel_load_addr,
> -			unsigned long kernel_size,
> -			char *initrd, unsigned long initrd_len,
> -			char *cmdline)
> +int load_other_segments(struct kimage *image, unsigned long kernel_load_addr,
> +			unsigned long kernel_size)
>  {
> -	struct kexec_buf kbuf = {};
> +	unsigned long initrd_load_addr = 0, orig_segments = image->nr_segments;
> +	struct kexec_buf kbuf = {
> +		.image = image,
> +		/* not allocate anything below the kernel */
> +		.buf_min = kernel_load_addr + kernel_size,
> +		.buf_max = ULONG_MAX,
> +	};
>  	void *dtb = NULL;
> -	unsigned long initrd_load_addr = 0, dtb_len,
> -		      orig_segments = image->nr_segments;
>  	int ret = 0;
>  
> -	kbuf.image = image;
> -	/* not allocate anything below the kernel */
> -	kbuf.buf_min = kernel_load_addr + kernel_size;
> -
>  #ifdef CONFIG_CRASH_DUMP
>  	/* load elf core header */
> -	void *headers;
> -	unsigned long headers_sz;
>  	if (image->type == KEXEC_TYPE_CRASH) {
> -		ret = crash_prepare_headers(true, &headers, &headers_sz, NULL);
> -		if (ret) {
> -			pr_err("Preparing elf core header failed\n");
> +		ret = kexec_prepare_elf_core_header(image, true, NULL);
> +		if (ret)
>  			goto out_err;
> -		}
>  
> -		kbuf.buffer = headers;
> -		kbuf.bufsz = headers_sz;
> -		kbuf.mem = KEXEC_BUF_MEM_UNKNOWN;
> -		kbuf.memsz = headers_sz;
>  		kbuf.buf_align = SZ_64K; /* largest supported page size */
> -		kbuf.buf_max = ULONG_MAX;
>  		kbuf.top_down = true;
> +		kbuf.memsz = image->elf_headers_sz;
>  
> -		ret = kexec_add_buffer(&kbuf);
> -		if (ret) {
> -			vfree(headers);
> +		ret = kexec_add_elf_core_header(image, &kbuf);
> +		if (ret)
>  			goto out_err;
> -		}
> -
> -		vfree(image->elf_headers);
> -		image->elf_headers = headers;
> -		image->elf_load_addr = kbuf.mem;
> -		image->elf_headers_sz = headers_sz;
> -
> -		kexec_dprintk("Loaded elf core header at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
> -			      image->elf_load_addr, kbuf.bufsz, kbuf.memsz);
>  
>  		ret = crash_load_dm_crypt_keys(image);
>  		if (ret)
> @@ -124,56 +103,32 @@ int load_other_segments(struct kimage *image,
>  #endif
>  
>  	/* load initrd */
> -	if (initrd) {
> -		kbuf.buffer = initrd;
> -		kbuf.bufsz = initrd_len;
> -		kbuf.mem = KEXEC_BUF_MEM_UNKNOWN;
> -		kbuf.memsz = initrd_len;
> +	if (image->initrd_buf) {
>  		kbuf.buf_align = 0;
>  		/* within 1GB-aligned window of up to 32GB in size */
>  		kbuf.buf_max = round_down(kernel_load_addr, SZ_1G)
>  						+ (unsigned long)SZ_1G * 32;
>  		kbuf.top_down = false;
>  
> -		ret = kexec_add_buffer(&kbuf);
> +		ret = kexec_add_initrd(image, &kbuf);
>  		if (ret)
>  			goto out_err;
>  		initrd_load_addr = kbuf.mem;
> -
> -		kexec_dprintk("Loaded initrd at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
> -			      initrd_load_addr, kbuf.bufsz, kbuf.memsz);
>  	}
>  
>  	/* load dtb */
> -	dtb = of_kexec_alloc_and_setup_fdt(image, initrd_load_addr,
> -					   initrd_len, cmdline, 0);
> -	if (!dtb) {
> -		pr_err("Preparing for new dtb failed\n");
> -		ret = -EINVAL;
> -		goto out_err;
> -	}
> -
> -	/* trim it */
> -	fdt_pack(dtb);
> -	dtb_len = fdt_totalsize(dtb);
> -	kbuf.buffer = dtb;
> -	kbuf.bufsz = dtb_len;
> -	kbuf.mem = KEXEC_BUF_MEM_UNKNOWN;
> -	kbuf.memsz = dtb_len;
>  	/* not across 2MB boundary */
>  	kbuf.buf_align = SZ_2M;
>  	kbuf.buf_max = ULONG_MAX;
>  	kbuf.top_down = true;
>  
> -	ret = kexec_add_buffer(&kbuf);
> +	ret = of_kexec_add_fdt(image, &kbuf, initrd_load_addr,
> +			       image->cmdline_buf, &dtb);
>  	if (ret)
>  		goto out_err;
>  	image->arch.dtb = dtb;
>  	image->arch.dtb_mem = kbuf.mem;
>  
> -	kexec_dprintk("Loaded dtb at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
> -		      kbuf.mem, kbuf.bufsz, kbuf.memsz);
> -
>  	return 0;
>  
>  out_err:


