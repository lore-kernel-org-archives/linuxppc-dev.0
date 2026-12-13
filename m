Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FBBF606A32D
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 14:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4t7G9u0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnQb50Hgdz3bjc;
	Mon, 14 Dec 2026 01:25:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797171953;
	cv=none; b=lwTsxoj+5Az3U76dpkaYqBq4ePWJu2zTqY56wtcvzzexkMH5Zu5iD6Oy1LKEMamapmMGYrvpVmjdIgYOVYd6ARlP8zHXVxURod4z75vFc/N0CN/gua1olM8TroJSGTYIAjROPXsKyx3kBLSlkJAfDekv6znjUbn8kEcgNvz8XGjOL7kpF3vWllPmUH2Z4ESan+wvuO9SXYIMlZ7t8OxK47aQd3O7MIDHP2v9VMAzl0mbrufr4wJAtdUX/gw62zsIm4T/EOpzVIcCKLEqGMODYyZEjzvvYhMEQ+HrIyZ5+2qfEvI5+igZmTl2TPX0MLMbfg+ut6aOUB2scpHZD3NwTg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797171953; c=relaxed/relaxed;
	bh=2AbEvKPbhhnDoVZkUhed/ax5bGyAdO4c/xLwZw3Asgw=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=LRrblRKE2FIsZDdcvTWtw/+Rl1Pnl23CiM0iopuFHyUvUcLv7yXw2shhacII8bxP5gUsmWsVtuy//a1EHGjH9ZA7b33ObD8PndL2/K8ekc1cB4vVLUApmOtSXKXZay94L4pmsSyHlHyKlkmINgqUOzZNYFo1JeBnsHjHtW8WCNuLEQ378EQI9U7kDA8vep2jsOF0wcAuZxmSkSym/6KzRca9fEES3hbj8i+ntoDFm6xvg0tG7F06BFf+Q1K4dW8IhvsULfdTouRkwpGkZNB6v+xCmJFPBeqKXftvB2+M63LvRGC4VyBDu6Co+T62WpBb9X3KUdu+vHL1PocueoSX7Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4t7G9u0; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=rppt@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4t7G9u0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=rppt@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnQb421Jfz30WF
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 01:25:52 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3EFCB401AE;
	Sun, 13 Dec 2026 14:25:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 052921F01566;
	Sun, 13 Dec 2026 14:25:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797171950;
	bh=2AbEvKPbhhnDoVZkUhed/ax5bGyAdO4c/xLwZw3Asgw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Z4t7G9u0zYiU8GDmzbkTbb9/uoFyxNC4kX0D5cAr2wq8DL7igVSiDhbJ+HY3Hvygs
	 8UmMsf/OO5jR2yIK6kB/9Bci72CRYUrylm+A6yPFT38x2I74d2ZiLwinQIw9jEy0ZV
	 lDXjrOTVSATDLSO3dgf3ek0/Tc6TuT5phhCZ7M14eX3g9FjCIeCUBahnPQwjkziHmX
	 zorMLqE5Mv7jJftobb2jRuF/injm/Oj3vgcA07iBVZbOt77z6q7DAUlVoVrHQiLubw
	 qoSxJU3i9gPyVBAeHtpSYRxAX6HbBYY7nVVtnEIkfGsy8oXl6iofqqMesWdp2EOwWS
	 m978nRaMmr8KA==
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v9 10/11] arm64: kexec_file: Fix CMA segment placement
 retries
From: Mike Rapoport <rppt@kernel.org>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
 chenhuacai@kernel.org, kernel@xen0n.name, maddy@linux.ibm.com, 
 mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, 
 ritesh.list@gmail.com, sshegde@linux.ibm.com, pjw@kernel.org, 
 palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, tglx@kernel.org, 
 mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com, 
 robh@kernel.org, saravanak@kernel.org, akpm@linux-foundation.org, 
 baoquan.he@linux.dev, rppt@kernel.org, pasha.tatashin@soleen.com, 
 pratyush@kernel.org, ben@cressey.dev, leitao@debian.org, 
 mpilaniy@redhat.com, yeoreum.yun@arm.com, coiby.xu@gmail.com, 
 Yeking@Red54.com, prudo@redhat.com, bradley.morgan@linux.dev, 
 sourabhjain@linux.ibm.com, blum@kernel.org, hbathini@linux.ibm.com, 
 qirui.001@bytedance.com, hui.wang@canonical.com, sohammetha01@gmail.com, 
 guoren@kernel.org, gaohan@iscas.ac.cn, ionut.nechita@windriver.com, 
 vishal.l.verma@intel.com, seanjc@google.com, ardb@kernel.org, arnd@arndb.de, 
 tzimmermann@suse.de, kas@kernel.org, rick.p.edgecombe@intel.com, 
 mhklinux@outlook.com, piliu@redhat.com, shradhagupta@linux.microsoft.com, 
 thuth@redhat.com, ebiggers@kernel.org, me@linux.beauty, 
 mclapinski@google.com, graf@amazon.com, tangyouling@kylinos.cn, 
 x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, kexec@lists.infradead.org
In-Reply-To: <20261127100925.3019877-11-ruanjinjie@huawei.com>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-11-ruanjinjie@huawei.com>
Date: Sun, 13 Dec 2026 16:24:44 +0200
Message-Id: <179717188471.3624414.10906911884708599352.b4-review@b4>
X-Mailer: b4 0.16.1-dev
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jinjie,

> The file-based kexec system call places segments with kexec_add_buffer(),
> which takes them from CMA when kexec_alloc_contig() succeeds, to avoid
> copying the payload at kexec time.
> 
> When load_other_segments() cannot place the initrd or the DTB, the
> segments of the attempt are dropped but their CMA pages are leaked.
> Release them with kexec_rollback_segments() in the retry loop and in the
> error path of load_other_segments().
> 
> The loop makes progress by advancing buf_min past a segment placed by the
> walk.  kexec_alloc_contig() ignores buf_min, so once the pages of a CMA
> segment are released, the next attempt can get the same region again and
> the retry makes no progress.  Disable CMA for the retry.
> 
> A CMA segment can be anywhere in RAM, so moving buf_min to its end can
> raise the walk's lower bound close to the top of memory and leave the
> retry with too little space for the initrd and DTB, failing with
> -EADDRNOTAVAIL.  Only advance buf_min for segments found by the walk.
> 
> Tested with a non-crash kexec_file_load() on QEMU virt, 1 GiB RAM and
> cma=64M, which places CMA at the top of RAM.
> 
> Before the fix:
> 	The retry leaks the CMA pages and kexec_file_load() returns
> 	-EADDRNOTAVAIL even though RAM below CMA is free.
> 
> After the fix:
> 	The kernel and initrd are placed below CMA and the second
> 	kernel boots.
> 
> Fixes: 07d24902977e ("kexec: enable CMA based contiguous allocation")
> Cc: Catalin Marinas <catalin.marinas@arm.com>
> Cc: Will Deacon <will@kernel.org>
> Cc: Breno Leitao <leitao@debian.org>
> Cc: Pratyush Yadav <pratyush@kernel.org>
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Yeoreum Yun <yeoreum.yun@arm.com>
> Cc: Baoquan He <bhe@redhat.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
>  arch/arm64/kernel/kexec_image.c        | 12 ++++++++----
>  arch/arm64/kernel/machine_kexec_file.c |  2 +-
>  2 files changed, 9 insertions(+), 5 deletions(-)
>
> diff --git a/arch/arm64/kernel/kexec_image.c b/arch/arm64/kernel/kexec_image.c
> index a2a7c283b3318..1cbb3c73c6e95 100644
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

"always returns CMA memory" is not quite right, kexec_alloc_contig() can
fail and we fall back to the walk. The point is that it ignores buf_min
and buf_max, so advancing buf_min past a CMA segment does not prevent
getting the same pages again.

> -		image->nr_segments -= 1;
> -		kbuf.buf_min = kernel_segment->mem + kernel_segment->memsz;
> +		if (image->segment_cma[kernel_segment_number])
> +			image->no_cma = true;

image->no_cma is set from KEXEC_FILE_NO_CMA, and here it becomes
internal state that disables CMA for the rest of this load, including
the initrd and DTB on the next attempt. That's fine, but please say so
in the comment so nobody mistakes it for a user-only flag later.

-- 
Sincerely yours,
Mike.


