Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66908606A32E
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 08:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=UpOtJMtA
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnt2F10NKz2xmV;
	Mon, 14 Dec 2026 19:02:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=113.46.200.227
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797235349;
	cv=none; b=OHNTVaR2eAtDubdHgpJ8CRMlBLPKZHhGjqALUAVL+e4y4mf03dKW9SRjNACs2Hg/O8CDy61bsxzAc38KN9TTGvKXwrIacPHJmAypM56o4i0uv5BMtidbHHCzsbZyGurQjWALm7ovPzq68zbqhFaVaqwL+5tgvrl1pF6w+h7tjFypXw8Qaa9NFJwrDO5OO2JDpSWUJUKEZ5SjnFDtvZ01tl+X67BwKc49Ug4ANT1khlhJOp0WVOm9svlom6B3efXer/YgcXdjK0pfQD68HwdoN7RrPwmTRemOvdhBXfqnW2hGTSNh8hF2H8YHQJcl2DuMXJaMKyIpyf8v4aY7xTMXSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797235349; c=relaxed/relaxed;
	bh=TJqGMIH8P5S1QBsp4HS1pq34bOmpLX+4+i63zvGS9JM=;
	h=Message-ID:Date:MIME-Version:Subject:To:References:From:
	 In-Reply-To:Content-Type; b=f2LpZH9kJpyHH9SRXkkEYViy9tuz/XK7aqyMS4WqdCYDEkqMl7YGYsSMYN4VdFEgyxeHMZIQqGbwZr1gIuw40crtHKGg5beECguo7/1dQ6xV++zn1dVQpT64DnW30PfE8hHZSc/ya8D9injBHekLTkBZOjZgVClVvHZDn6oyCAvbMC5l1eLZ7JUllvmpllv93AAFWPy0WtIpkre/jSq8w621JtcqkaggwilUImqxjIicLlNIAM0Gj/9AWpiPmxulPDTYxtNERVJabrNuRwN/JPZ2PwbpcfS1lk2w82pWAGthhbuMXPzTcIR18oN/i9K5tx9Cb1BJQ733Yif3O/lxCA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com; dkim=pass (1024-bit key; unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=UpOtJMtA; dkim-atps=neutral; spf=pass (client-ip=113.46.200.227; helo=canpmsgout12.his.huawei.com; envelope-from=ruanjinjie@huawei.com; receiver=lists.ozlabs.org) smtp.mailfrom=huawei.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=UpOtJMtA;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=huawei.com (client-ip=113.46.200.227; helo=canpmsgout12.his.huawei.com; envelope-from=ruanjinjie@huawei.com; receiver=lists.ozlabs.org)
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnt2C3TJkz2xQD
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 19:02:27 +1100 (AEDT)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=TJqGMIH8P5S1QBsp4HS1pq34bOmpLX+4+i63zvGS9JM=;
	b=UpOtJMtAbcM/U6XELUHj/U4D0d7FooqRLL2xH7PsXumb1Kug5Fh5294K4UpCoIybVlibaGqvf
	FsLZeOLZL2ldCXcN5fHUAK9AaSjWucco191c6Cz+dhKYrFTxJymEvBpfGmJoXPMpngj801XPKoM
	0LjEwtDGeyHCxCoN5q2upww=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jnt076nzHznTVP;
	Mon, 14 Dec 2026 16:00:39 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id D5D8C4057C;
	Mon, 14 Dec 2026 16:02:20 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 16:02:18 +0800
Message-ID: <300fb448-88cb-48c3-b058-41fd7ef48d9e@huawei.com>
Date: Mon, 14 Dec 2026 16:02:17 +0800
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
Subject: Re: [PATCH v9 04/11] LoongArch: kexec_file: Load the other segments
 with common helpers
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
 <20261127100925.3019877-5-ruanjinjie@huawei.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261127100925.3019877-5-ruanjinjie@huawei.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/11/27 18:09, Jinjie Ruan 写道:
> Use the common segment helpers to load the elf core header and the initrd
> instead of open coding them. The initrd and the command line come from
> the image.
> 
> Cc: Huacai Chen <chenhuacai@kernel.org>
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Baoquan He <baoquan.he@linux.dev>
> Cc: Mike Rapoport <rppt@kernel.org>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---

Hi Huacai, Xuerui,

Do you agree with this rework? As Mike pointed out, your acked-by and
reviewed-by are very much needed.

Thanks,
Jinjie


>  arch/loongarch/include/asm/kexec.h         |  3 +-
>  arch/loongarch/kernel/kexec_efi.c          |  3 +-
>  arch/loongarch/kernel/kexec_elf.c          |  3 +-
>  arch/loongarch/kernel/machine_kexec_file.c | 71 +++++++---------------
>  4 files changed, 25 insertions(+), 55 deletions(-)
> 
> diff --git a/arch/loongarch/include/asm/kexec.h b/arch/loongarch/include/asm/kexec.h
> index 6be136e9f0a0..b000e97c95f6 100644
> --- a/arch/loongarch/include/asm/kexec.h
> +++ b/arch/loongarch/include/asm/kexec.h
> @@ -51,8 +51,7 @@ int arch_kimage_file_post_load_cleanup(struct kimage *image);
>  #define arch_kimage_file_post_load_cleanup arch_kimage_file_post_load_cleanup
>  
>  extern int load_other_segments(struct kimage *image,
> -		unsigned long kernel_load_addr, unsigned long kernel_size,
> -		char *initrd, unsigned long initrd_len, char *cmdline, unsigned long cmdline_len);
> +		unsigned long kernel_load_addr, unsigned long kernel_size);
>  #endif
>  
>  typedef void (*do_kexec_t)(unsigned long efi_boot,
> diff --git a/arch/loongarch/kernel/kexec_efi.c b/arch/loongarch/kernel/kexec_efi.c
> index 28a1d0420ba3..4824c47907ac 100644
> --- a/arch/loongarch/kernel/kexec_efi.c
> +++ b/arch/loongarch/kernel/kexec_efi.c
> @@ -77,8 +77,7 @@ static void *efi_kexec_load(struct kimage *image,
>  		/* Try to load additional data */
>  		kernel_segment = &image->segment[kernel_segment_number];
>  		ret = load_other_segments(image, kernel_segment->mem,
> -					  kernel_segment->memsz, initrd,
> -					  initrd_len, cmdline, cmdline_len);
> +					  kernel_segment->memsz);
>  		if (!ret)
>  			break;
>  
> diff --git a/arch/loongarch/kernel/kexec_elf.c b/arch/loongarch/kernel/kexec_elf.c
> index 1b6b64744c7f..6fda49de330f 100644
> --- a/arch/loongarch/kernel/kexec_elf.c
> +++ b/arch/loongarch/kernel/kexec_elf.c
> @@ -83,8 +83,7 @@ static void *elf_kexec_load(struct kimage *image,
>  
>  	/* Load additional data */
>  	kernel_segment = &image->segment[kernel_segment_number];
> -	ret = load_other_segments(image, kernel_segment->mem, kernel_segment->memsz,
> -				  initrd, initrd_len, cmdline, cmdline_len);
> +	ret = load_other_segments(image, kernel_segment->mem, kernel_segment->memsz);
>  	if (ret < 0)
>  		goto out;
>  
> diff --git a/arch/loongarch/kernel/machine_kexec_file.c b/arch/loongarch/kernel/machine_kexec_file.c
> index f16d9ab14726..00940f20b45e 100644
> --- a/arch/loongarch/kernel/machine_kexec_file.c
> +++ b/arch/loongarch/kernel/machine_kexec_file.c
> @@ -115,19 +115,20 @@ static void cmdline_add_elfcorehdr(struct kimage *image, unsigned long *cmdline_
>   * locations, this function will undo changes to the image and return non zero.
>   */
>  int load_other_segments(struct kimage *image,
> -			unsigned long kernel_load_addr, unsigned long kernel_size,
> -			char *initrd, unsigned long initrd_len, char *cmdline, unsigned long cmdline_len)
> +			unsigned long kernel_load_addr, unsigned long kernel_size)
>  {
> -	int ret = 0;
> +	struct kexec_buf kbuf = {
> +		.image = image,
> +		/* Don't allocate anything below the kernel */
> +		.buf_min = kernel_load_addr + kernel_size,
> +		.buf_max = ULONG_MAX,
> +	};
>  	unsigned long cmdline_tmplen = 0;
>  	unsigned long initrd_load_addr = 0;
>  	unsigned long orig_segments = image->nr_segments;
> +	char *cmdline = image->cmdline_buf;
>  	char *modified_cmdline = NULL;
> -	struct kexec_buf kbuf = {};
> -
> -	kbuf.image = image;
> -	/* Don't allocate anything below the kernel */
> -	kbuf.buf_min = kernel_load_addr + kernel_size;
> +	int ret = 0;
>  
>  	modified_cmdline = kzalloc(COMMAND_LINE_SIZE, GFP_KERNEL);
>  	if (!modified_cmdline)
> @@ -140,79 +141,51 @@ int load_other_segments(struct kimage *image,
>  #ifdef CONFIG_CRASH_DUMP
>  	/* Load elf core header */
>  	if (image->type == KEXEC_TYPE_CRASH) {
> -		void *headers;
> -		unsigned long headers_sz;
> -
> -		ret = crash_prepare_headers(true, &headers, &headers_sz, NULL);
> -		if (ret < 0) {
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
> -		if (ret < 0) {
> -			vfree(headers);
> +		ret = kexec_add_elf_core_header(image, &kbuf);
> +		if (ret)
>  			goto out_err;
> -		}
> -
> -		if (unlikely(image->elf_headers))
> -			vfree(image->elf_headers);
> -
> -		image->elf_headers = headers;
> -		image->elf_load_addr = kbuf.mem;
> -		image->elf_headers_sz = headers_sz;
> -
> -		kexec_dprintk("Loaded elf core header at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
> -			      image->elf_load_addr, kbuf.bufsz, kbuf.memsz);
>  
>  		/* Add the mem=size@start parameter to the command line */
>  		cmdline_add_mem(&cmdline_tmplen, modified_cmdline);
>  
>  		/* Add the elfcorehdr=size@start parameter to the command line */
> -		cmdline_add_elfcorehdr(image, &cmdline_tmplen, modified_cmdline, headers_sz);
> +		cmdline_add_elfcorehdr(image, &cmdline_tmplen, modified_cmdline,
> +				       image->elf_headers_sz);
>  	}
>  #endif
>  
>  	/* Load initrd */
> -	if (initrd) {
> -		kbuf.buffer = initrd;
> -		kbuf.bufsz = initrd_len;
> -		kbuf.mem = KEXEC_BUF_MEM_UNKNOWN;
> -		kbuf.memsz = initrd_len;
> +	if (image->initrd_buf) {
>  		kbuf.buf_align = 0;
>  		/* within 1GB-aligned window of up to 32GB in size */
>  		kbuf.buf_max = round_down(kernel_load_addr, SZ_1G) + (unsigned long)SZ_1G * 32;
>  		kbuf.top_down = false;
>  
> -		ret = kexec_add_buffer(&kbuf);
> -		if (ret < 0)
> +		ret = kexec_add_initrd(image, &kbuf);
> +		if (ret)
>  			goto out_err;
>  		initrd_load_addr = kbuf.mem;
>  
> -		kexec_dprintk("Loaded initrd at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
> -			      initrd_load_addr, kbuf.bufsz, kbuf.memsz);
> -
>  		/* Add the initrd=start,size parameter to the command line */
>  		cmdline_add_initrd(image, &cmdline_tmplen, modified_cmdline, initrd_load_addr);
>  	}
>  
> -	if (cmdline_len + cmdline_tmplen > COMMAND_LINE_SIZE) {
> +	if (image->cmdline_buf_len + cmdline_tmplen > COMMAND_LINE_SIZE) {
>  		pr_err("Appending command line exceeds COMMAND_LINE_SIZE\n");
>  		ret = -EINVAL;
>  		goto out_err;
>  	}
>  
> -	memcpy(modified_cmdline + cmdline_tmplen, cmdline, cmdline_len);
> -	cmdline = modified_cmdline;
> -	image->arch.cmdline_ptr = (unsigned long)cmdline;
> +	memcpy(modified_cmdline + cmdline_tmplen, cmdline, image->cmdline_buf_len);
> +	image->arch.cmdline_ptr = (unsigned long)modified_cmdline;
>  
>  	return 0;
>  


