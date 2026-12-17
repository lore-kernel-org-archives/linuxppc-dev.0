Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45FEA606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 15:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Dpxvn5/u
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqvRQ6yTYz3bmS;
	Fri, 18 Dec 2026 02:12:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797520370;
	cv=none; b=VrPG36Fg7715JBOOFRre8AMPrylvXyV3IQSjQU9nC8qbP2BKEVKaJfpBTnDUFoE7Wp4c7gpaypymC7yrSv2pKPOxyMOQ8OFW9lAsfSOl0ipQO6B8Slu98NU12lemqYnSNeNpysTnHv3LIRjSjKmFhIktg+/nLviU4Of0QGq8lmE+vhKt3Dwa1sH4HHTz9ZB53zxFIVrhv+ArXOwQopvUnK2H2Hkq9n5Ft6IH7z1u9vrz42nJAXdcA1+8Bg022BYXyHxkuja5PzARZGuwaorWCBU1c0D9kT/FjeMVUpESuFjgo94Cxiquwo2c2w7BnaG41x3xTlbYjk+2MaaOy5IlHw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797520370; c=relaxed/relaxed;
	bh=XBdK9RM60JNHyEmCLULX/Qxy93gXxX7+Mm0Q/Xn71bA=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=MtJ9DMGG4ybDgreM73yFcaY9eAjzqb3sQS8iAIseEoCfXIQBoLntlKK4BMsMkhCvu8aJ2I5RRxDQrYljmYdVpzkAz9FBkTV4hygdfqGVdJ2ycYsDJ4f1PoUlbg4vKTXS9gw7w01k1rHLOw+GinWyA1cILFRkj2HLdiE+8U5GvgoCHD7JJSFMp/nobsAjFa9z47B3H93vqjYUJwkoL9zLMSJ60VbBdk+b8ALRlchZR9Y6mUqFuR+ElbvJPaMMt/4GFHTRFhw44vTzigfti4YRbGcVgxtjbpEcA01tlDlRkxuuAh4qqYIBG7b4/ocFnTEVNAvHBDX3ztE3CyZUoodUIA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com; dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Dpxvn5/u; dkim-atps=neutral; spf=pass (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=catalin.marinas@arm.com; receiver=lists.ozlabs.org) smtp.mailfrom=arm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Dpxvn5/u;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arm.com (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=catalin.marinas@arm.com; receiver=lists.ozlabs.org)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqvRP6x6Qz3bmM
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 02:12:49 +1100 (AEDT)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D5EC1143D;
	Thu, 17 Dec 2026 07:12:15 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4C6D63F632;
	Thu, 17 Dec 2026 07:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797520338; bh=iBXAgzni2PfACNLu7jEhT9ihpsbYQyVQB0abPYZVLP0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Dpxvn5/ujki8vjPpFSQxAqspFpjVs3knv/NUw4euQwVesAz/uFoDHqMjOOLVTFxod
	 PFXrFhY/5zOyT0+gsN4HNKasW9GK1ZJyC3KLLTLx8rVS7qY2NH9ESA4bL0pCpFXfZ5
	 bRue0k8cSvC2E26W7bj/CSP6Lh8NDUcgDNq1uLBc=
Date: Thu, 17 Dec 2026 15:12:06 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org,
	kernel@xen0n.name, maddy@linux.ibm.com, mpe@ellerman.id.au,
	npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
	sshegde@linux.ibm.com, pjw@kernel.org, palmer@dabbelt.com,
	aou@eecs.berkeley.edu, alex@ghiti.fr, tglx@kernel.org,
	mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com,
	hpa@zytor.com, robh@kernel.org, saravanak@kernel.org,
	akpm@linux-foundation.org, baoquan.he@linux.dev, rppt@kernel.org,
	pasha.tatashin@soleen.com, pratyush@kernel.org, ben@cressey.dev,
	leitao@debian.org, mpilaniy@redhat.com, yeoreum.yun@arm.com,
	coiby.xu@gmail.com, Yeking@red54.com, prudo@redhat.com,
	bradley.morgan@linux.dev, sourabhjain@linux.ibm.com,
	blum@kernel.org, hbathini@linux.ibm.com, qirui.001@bytedance.com,
	hui.wang@canonical.com, sohammetha01@gmail.com, guoren@kernel.org,
	gaohan@iscas.ac.cn, ionut.nechita@windriver.com,
	vishal.l.verma@intel.com, seanjc@google.com, ardb@kernel.org,
	arnd@arndb.de, tzimmermann@suse.de, kas@kernel.org,
	rick.p.edgecombe@intel.com, mhklinux@outlook.com, piliu@redhat.com,
	shradhagupta@linux.microsoft.com, thuth@redhat.com,
	ebiggers@kernel.org, me@linux.beauty, mclapinski@google.com,
	graf@amazon.com, tangyouling@kylinos.cn, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	kexec@lists.infradead.org
Subject: Re: [PATCH v9 10/11] arm64: kexec_file: Fix CMA segment placement
 retries
Message-ID: <ayP7xut2AUUv3AJg@arm.com>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-11-ruanjinjie@huawei.com>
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
In-Reply-To: <20261127100925.3019877-11-ruanjinjie@huawei.com>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 06:09:24PM +0800, Jinjie Ruan wrote:
> diff --git a/arch/arm64/kernel/kexec_image.c b/arch/arm64/kernel/kexec_image.c
> index a2a7c283b331..1cbb3c73c6e9 100644
> --- a/arch/arm64/kernel/kexec_image.c
> +++ b/arch/arm64/kernel/kexec_image.c
> @@ -109,11 +109,15 @@ static void *image_load(struct kimage *image,
>  			break;
>  
>  		/*
> -		 * We couldn't find space for the other segments; erase the
> -		 * kernel segment and try the next available hole.
> +		 * kexec_alloc_contig() ignores buf_min and always returns
> +		 * CMA memory, so disable it and keep buf_min.
>  		 */

As per Mike's point, maybe something like:

		/*
		 * kexec_alloc_contig() ignores buf_min, so a retry could get
		 * the same CMA block again. Disable CMA for the rest of this
		 * load and search from the current buf_min.
		 */

> -		image->nr_segments -= 1;
> -		kbuf.buf_min = kernel_segment->mem + kernel_segment->memsz;
> +		if (image->segment_cma[kernel_segment_number])
> +			image->no_cma = true;
> +		else
> +			kbuf.buf_min = kernel_segment->mem + kernel_segment->memsz;
> +
> +		kexec_rollback_segments(image, kernel_segment_number);
>  		kbuf.mem = KEXEC_BUF_MEM_UNKNOWN;

I don't have a better idea, so:

Acked-by: Catalin Marinas <catalin.marinas@arm.com>

