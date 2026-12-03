Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ADA5606A338
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 11:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dTiN1e3T
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgCSx6wPzz2xqt;
	Thu, 03 Dec 2026 22:44:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:39::4"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796291379;
	cv=none; b=dF0jrR6Mdri2hzWs1w1hCDMzcplBS3nbwIfhZB3Adn12h1HCrBohBzMea+nYs1AEhZiIebnCxPwrTFC5Xwlat9E5pux4fD2+36OtThfwl0HDDFYwR5ok9fZY7n3hnOF5Z/0TAzg3fbuFujY9HrIbNDvxZ2c9e20gFeMTmtqaETEwHvMlhdWvLFNs2cpBuhoxowmImAjrccyqgCOgMGSz/N5mcI3iJm2P6kTPoGw/vYA2Lx9Ah6vghBjzXK/1wXofsp1bR3MNOqBgNJcHMeHw/jX4KoX5r3KGJhsq5klZbXWyd8dUe891scvH8t+20H45gJlILTu/87B0QcOdXVW2EA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796291379; c=relaxed/relaxed;
	bh=yQthc2JFTgxojfnVSiPP5eVYZb0zkbh5M1chqpMV82E=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=cGUYXJQ8+REUgNg0owo0dG+roQ3hXMRJ3/3X4OKnrRdv81BhpJZoxZ92qofZaZO1v4fHg1iyrJF1L/c/jizJFHPH8X5DBCQBcp4rbLPSi40eqZxsPnWNv37Z204/GFgnI44yWJXQiJSdGnnIWP/Kkd9OXNRwUVF7abTKRTR+FV0maljDJi76+UrTxJxP6mqim/6Ddld9KoBRP2sJnFzRo/6+eXu8C8MrzmdAppfWjtfTuLludvUQpqePTXhw2LjzgTencdZkJvHXX9kPKLzw1zMIeM+67r3mUL+auibLebGFaaTSTSizVNY84dFS24ONH10kF82xtNu9ZM5SehO+SQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dTiN1e3T; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:39::4; helo=mail-pj2-x04.google.com; envelope-from=chenwandun1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dTiN1e3T;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:39::4; helo=mail-pj2-x04.google.com; envelope-from=chenwandun1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj2-x04.google.com (mail-pj2-x04.google.com [IPv6:2607:f8b0:4864:39::4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jg8wy1YFxz2xGw
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 20:49:37 +1100 (AEDT)
Received: by mail-pj2-x04.google.com with SMTP id d9443c01a7336-2f14313e64eso20709965ad.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 01:49:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291374; x=1796896174; darn=lists.ozlabs.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yQthc2JFTgxojfnVSiPP5eVYZb0zkbh5M1chqpMV82E=;
        b=dTiN1e3TvzJwXtHuf3L11xYyZEROYAL3nECAlRERP6zYoROr7FVYxKdG0ts94Eqjkt
         gIO1vTY+5dG2rufxppHWpiFY8+P/IUWh0tbNpdSacaEPdFNe+Whrt6jbQX5+OQ6dRTDM
         wUdbkHJNehhUX4yGas+SP4qMh1GH6+KfFrsM79YNFZemaSISlDEoQ5OY91V8XUhnbrH2
         Lt/MsobQkPBq0b8TJyiVKRjYy+Anm0Ad4+15bLWy/tLLOsKF4LFXNygvdTVt8hW/DxPq
         BrU0TOVzyfePtyqaxn1MVLZSgYIa16u2OCZ7/TkogBdAfcDAUTaC1K8GAzmPVYsNWjcs
         F0Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291374; x=1796896174;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yQthc2JFTgxojfnVSiPP5eVYZb0zkbh5M1chqpMV82E=;
        b=H1hM/+tfy7tWuhXwpybSlHuBmhNNz9ojVZ5Rz0Nl3uITgurANqNg8inDmIpu9zRb9Q
         5sCYxCg4y/3ZsLh/yAZKr8kJ81PIwX8MUeHcOw7E/dwGpywTz2HJJ+A7IOY9WF0K0TaL
         1eL+Vz3L9pWEHZLXcf8GDldiKX/qbyPUFUmym54Bdok2G3NmEoC+/F/vbEOetfM2NFBM
         gb2td3FAXQoBDcPMQdMLYv3W5k7k7D37JNWpufwDrL6uOdRO/aLChWSf387Od424uBmz
         FdhYLA5ELxgpbxS19GQdqH8sfszKpvCHPcGOjESz22ml3qrlr2IORxU1kyb9KypbQwnp
         2+4A==
X-Forwarded-Encrypted: i=1; AL+hErGPNfdXQMeT9Vup5uKy1Gk3N4nOAw1lAMTHDKuJiYhyimpCIobBFQ8K8kt0yVxwyVyuk6BIujTY114yq30=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+VRT9+/1CBPN5oBXVZEUgMMRYfo6po1Woqfygvnzh4vxkdEesb
	AoBlW7IetQmBZaJGTlyhvhoDsGzbftSs4fN0q1i9XQKeS8wIvYkuoIiD
X-Gm-Gg: AZFdTZcGxsA/72/7UH2HuuAtmAZXGvrE48GfioA12WPyxi/0k2Sj3z923FnsxF+geNV
	PIoVzqW3ven9INl9w5sjASaRgJFAJ6VfDoTjktDLoTUloT/XvWg9+c8vg/vkiZCDOREMw52Y1tF
	6RlYTZotkgIOrqtT2ftVjj0JUPwjPnMjknLJlEMKWVRgPbLaJfGmrC8yseWJv6M2XgImfpzZAev
	qCWB0sM48EMVUKhkwYznHQH/95eijnrqjPAl086LNVu+8LAE9Q65tQFVrnsV3t9gJS9r47KY+1r
	iM2e+KT5qGrmia/BckVSIPZ900jT9Ng+MmFbzH4Pv9t9iuxpqXvgEA2lpi4kBldxQHT1mKjytmR
	EhNyVdL6sgDpjNr8WDUQwqqkKvslhuvnR++3mCu7javi4aLUw38lQ+Nk+XJmm378J3JtK74u3Th
	goAxTjzauVLPp46UiPQGwPfXMjyo83pMZLQrVgIXp+myBA602ysq+Xt0l9V1n5sVpp55Zfl6RMm
	k1xgJRoPI8ajMxFbZfsj3Uvpl0CKvpBXBE/udJSo8O4Wc1Y9HXq6FobUkM3wy8spiHQhtKuaTQk
	i6F4O9iBK4sdSPfwi2LZ0S5zAaeJ0szyIEJxPru/YQb41f0Z
X-Received: by 2002:a17:903:987:b0:2f1:7311:e4bc with SMTP id d9443c01a7336-2f17311e633mr58757725ad.18.1796291374219;
        Thu, 03 Dec 2026 01:49:34 -0800 (PST)
Received: from PC-Lenovo ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f15f6c27cfsm47337065ad.35.2026.12.03.01.49.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:49:33 -0800 (PST)
Date: Thu, 3 Dec 2026 17:48:52 +0800
From: Wandun Chen <chenwandun1@gmail.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	chenhuacai@kernel.org, kernel@xen0n.name, maddy@linux.ibm.com, mpe@ellerman.id.au, 
	npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, 
	hpa@zytor.com, robh@kernel.org, saravanak@kernel.org, akpm@linux-foundation.org, 
	baoquan.he@linux.dev, rppt@kernel.org, pasha.tatashin@soleen.com, pratyush@kernel.org, 
	ben@cressey.dev, leitao@debian.org, mpilaniy@redhat.com, yeoreum.yun@arm.com, 
	coiby.xu@gmail.com, Yeking@red54.com, prudo@redhat.com, bradley.morgan@linux.dev, 
	sourabhjain@linux.ibm.com, blum@kernel.org, hbathini@linux.ibm.com, qirui.001@bytedance.com, 
	hui.wang@canonical.com, sohammetha01@gmail.com, guoren@kernel.org, gaohan@iscas.ac.cn, 
	ionut.nechita@windriver.com, vishal.l.verma@intel.com, seanjc@google.com, ardb@kernel.org, 
	arnd@arndb.de, tzimmermann@suse.de, kas@kernel.org, rick.p.edgecombe@intel.com, 
	mhklinux@outlook.com, piliu@redhat.com, shradhagupta@linux.microsoft.com, 
	thuth@redhat.com, ebiggers@kernel.org, me@linux.beauty, mclapinski@google.com, 
	graf@amazon.com, tangyouling@kylinos.cn, x86@kernel.org, 
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	kexec@lists.infradead.org
Subject: Re: [PATCH v9 02/11] kexec: Add helpers to load the elf core header,
 initrd and FDT
Message-ID: <6qertvtuc6g7lx2f2r4pmvivbhw6m3orwlg5m6k3kr3kshzaqy@w33lihepgyhd>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-3-ruanjinjie@huawei.com>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127100925.3019877-3-ruanjinjie@huawei.com>
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 06:09:16PM +0800, Jinjie Ruan wrote:
> arm64, LoongArch and RISC-V load the kdump kernel's elf core header and
> initrd by hand, and arm64 and RISC-V also build the device tree for the
> kexec kernel and place it as a segment.  Add helpers for them so that
> every architecture keeps its own placement policy, which the caller
> puts into the kexec_buf:
> 
> - kexec_prepare_elf_core_header() builds the header once per image and
>   returns the number of memory ranges, which x86 needs to size its
>   crash hotplug reservation.
> 
> - kexec_add_elf_core_header() places the prepared header as a segment.
>   The caller provides the kexec_buf with its placement policy and the
>   size to reserve: x86 and powerpc put their crash hotplug reservation
>   there, the other architectures the header size.
> 
> - kexec_add_initrd() places the initrd from the image.
> 
> - of_kexec_add_fdt() builds the device tree for the kexec kernel, packs
>   it and places it.
> 
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Baoquan He <baoquan.he@linux.dev>
> Cc: Mike Rapoport <rppt@kernel.org>
> Suggested-by: Mike Rapoport <rppt@kernel.org>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
>  drivers/of/kexec.c    | 35 +++++++++++++++++++++++++
>  include/linux/kexec.h |  6 +++++
>  include/linux/of.h    |  4 +++
>  kernel/kexec_file.c   | 60 +++++++++++++++++++++++++++++++++++++++++++
>  4 files changed, 105 insertions(+)
> 
> diff --git a/drivers/of/kexec.c b/drivers/of/kexec.c
> index bb4e0d9bfd38..a6f07c33fc40 100644
> --- a/drivers/of/kexec.c
> +++ b/drivers/of/kexec.c
> @@ -533,3 +533,38 @@ void *of_kexec_alloc_and_setup_fdt(const struct kimage *image,
>  
>  	return fdt;
>  }
> +
> +int of_kexec_add_fdt(struct kimage *image, struct kexec_buf *kbuf,
> +		     unsigned long initrd_load_addr, const char *cmdline,
> +		     void **fdt)
> +{
> +	void *new_fdt;
> +	int ret;
> +
> +	new_fdt = of_kexec_alloc_and_setup_fdt(image, initrd_load_addr,
> +					       image->initrd_buf_len,
> +					       cmdline, 0);
> +	if (!new_fdt) {
> +		pr_err("Preparing for new dtb failed\n");
> +		return -EINVAL;
> +	}
> +
> +	fdt_pack(new_fdt);
> +
> +	kbuf->buffer = new_fdt;
> +	kbuf->bufsz = kbuf->memsz = fdt_totalsize(new_fdt);
> +	kbuf->mem = KEXEC_BUF_MEM_UNKNOWN;
> +
> +	ret = kexec_add_buffer(kbuf);
> +	if (ret) {
> +		kvfree(new_fdt);
> +		return ret;
> +	}
> +
> +	*fdt = new_fdt;
> +
> +	kexec_dprintk("Loaded dtb at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
> +		      kbuf->mem, kbuf->bufsz, kbuf->memsz);
> +
> +	return 0;
> +}
> diff --git a/include/linux/kexec.h b/include/linux/kexec.h
> index bac11e940e74..491046a90ffa 100644
> --- a/include/linux/kexec.h
> +++ b/include/linux/kexec.h
> @@ -258,6 +258,12 @@ int kexec_kernel_verify_pe_sig(const char *kernel, unsigned long kernel_len);
>  
>  extern int kexec_add_buffer(struct kexec_buf *kbuf);
>  int kexec_locate_mem_hole(struct kexec_buf *kbuf);
> +int kexec_add_initrd(struct kimage *image, struct kexec_buf *kbuf);
> +#ifdef CONFIG_CRASH_DUMP
> +int kexec_prepare_elf_core_header(struct kimage *image, bool need_kernel_map,
> +				  unsigned long *nr_ranges);
> +int kexec_add_elf_core_header(struct kimage *image, struct kexec_buf *kbuf);
> +#endif
>  
>  #ifndef arch_kexec_apply_relocations_add
>  /*
> diff --git a/include/linux/of.h b/include/linux/of.h
> index 44d83133a65a..5934097e7a21 100644
> --- a/include/linux/of.h
> +++ b/include/linux/of.h
> @@ -480,10 +480,14 @@ int of_map_msi_id(const struct device_node *np, u32 id,
>  phys_addr_t of_dma_get_max_cpu_address(struct device_node *np);
>  
>  struct kimage;
> +struct kexec_buf;
>  void *of_kexec_alloc_and_setup_fdt(const struct kimage *image,
>  				   unsigned long initrd_load_addr,
>  				   unsigned long initrd_len,
>  				   const char *cmdline, size_t extra_fdt_size);
> +int of_kexec_add_fdt(struct kimage *image, struct kexec_buf *kbuf,
> +		     unsigned long initrd_load_addr, const char *cmdline,
> +		     void **fdt);
>  #else /* CONFIG_OF */
>  
>  static inline void of_core_init(void)
> diff --git a/kernel/kexec_file.c b/kernel/kexec_file.c
> index 1f128c6e6fa3..66f389346c2b 100644
> --- a/kernel/kexec_file.c
> +++ b/kernel/kexec_file.c
> @@ -109,6 +109,66 @@ static void kexec_free_elf_headers(struct kimage *image)
>  	image->elf_headers_sz = 0;
>  }
>  
> +#ifdef CONFIG_CRASH_DUMP
> +int kexec_prepare_elf_core_header(struct kimage *image, bool need_kernel_map,
> +				  unsigned long *nr_ranges)
> +{
> +	int ret;
> +
> +	/*
> +	 * The header does not depend on where the segments are placed, so
> +	 * the loaders' placement retries can reuse the same build.
> +	 */
> +	if (image->elf_headers)
> +		return 0;

The header is now built only at the first attempt and reused afterwards,
if new memory is hotplugged after that build, the reused header would miss
the newly added memory and the resulting vmcore would not cover it, is that
right?

Thanks,
Wandun
> +
> +	ret = crash_prepare_headers(need_kernel_map, &image->elf_headers,
> +				    &image->elf_headers_sz, nr_ranges);
> +	if (ret)
> +		pr_err("Preparing elf core header failed\n");
> +
> +	return ret;
> +}
> +
> +int kexec_add_elf_core_header(struct kimage *image, struct kexec_buf *kbuf)
> +{
> +	int ret;
> +
> +	kbuf->buffer = image->elf_headers;
> +	kbuf->bufsz = image->elf_headers_sz;
> +	kbuf->mem = KEXEC_BUF_MEM_UNKNOWN;
> +
> +	ret = kexec_add_buffer(kbuf);
> +	if (ret)
> +		return ret;
> +
> +	image->elf_load_addr = kbuf->mem;
> +
> +	kexec_dprintk("Loaded elf core header at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
> +		      image->elf_load_addr, kbuf->bufsz, kbuf->memsz);
> +
> +	return 0;
> +}
> +#endif /* CONFIG_CRASH_DUMP */
> +
> +int kexec_add_initrd(struct kimage *image, struct kexec_buf *kbuf)
> +{
> +	int ret;
> +
> +	kbuf->buffer = image->initrd_buf;
> +	kbuf->bufsz = kbuf->memsz = image->initrd_buf_len;
> +	kbuf->mem = KEXEC_BUF_MEM_UNKNOWN;
> +
> +	ret = kexec_add_buffer(kbuf);
> +	if (ret)
> +		return ret;
> +
> +	kexec_dprintk("Loaded initrd at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
> +		      kbuf->mem, kbuf->bufsz, kbuf->memsz);
> +
> +	return 0;
> +}
> +
>  /*
>   * Free up memory used by kernel, initrd, and command line. This is temporary
>   * memory allocation which is not needed any more after these buffers have
> -- 
> 2.34.1
> 

