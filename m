Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0E5606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 13:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnhtiKSF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpdXT3g4Wz3c1S;
	Wed, 16 Dec 2026 00:42:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797342169;
	cv=none; b=YSsz/6xwqn6x4wSTPQpBHN2a4bGYllvpY2dquX6NrtGSpS74a65DEv2ah2oK8K23BNpFAbLR7VCUFU4GszrDDvQcuLE6N7PMri17yvolkNA9ASrQ9scG52b613XWbcHs+BUl5QTYj1ZUXZlIr6VXm5BqG5oQJTxbE2TyKk3Elyxn23Jy+R7WiRwxDgbA4xPWttpPtE2N+HzUlTaXNNbsRs7HkrrmXTjhVhIGxh4IvmLuBi7yEO8M+FR7Ef7MsdKZd4fPK5T0D0lyOzS7b0hJiZ5I54LnSRzlg5W0vpZUv0/uP3Cw1R/K7PO/LvXtB3XdV9bO5F60jO3nPdPfJSW2/g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797342169; c=relaxed/relaxed;
	bh=5LVGA2RXsy67xCCNkgw7IS8IID1cqZt+Vcoa0wfYd8Y=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=NApnSxSj1uQU3++lXijG2UwSxVQgyZOUB8l+DncJQu2vh4RIka+6eldREM6MLV9mxdCF5NQNlXPGtMl0dDOF43Kl2ERZ3hXkSdkNrrR8GULHduocD/Qb1Fi0V03csgFZDDFqBEBnSzaQFzgL0bv34uJyjn2OLzk6lMbtD4Vyr7CcjpQ8Xgtp9LiBGwURjKh01q8RJmfAAEkGxEz2VxuqG+xPSszPnoFotCumIPwD3Fq/hVm7902aqBQI++CrPPSo927ycS+vL44OLCwUWdY8XKX78Sk2EQl3yXcVp1wCKbNrLOhIiUh3cLMAuHXzlb6Th9m1pPg1IfUTfTsTe6OunQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnhtiKSF; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=robh@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnhtiKSF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=robh@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpdXS27VRz3c1C
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 00:42:48 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D969F4344C;
	Tue, 15 Dec 2026 13:42:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE85E1F00936;
	Tue, 15 Dec 2026 13:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342162;
	bh=5LVGA2RXsy67xCCNkgw7IS8IID1cqZt+Vcoa0wfYd8Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GnhtiKSF2rrh5cXaoY2/TujefuWGr31+vAJbFXX4Z9xvQsVVgDITegrYD4O2b5uDa
	 N51WChf4EqkOf92CYsbKtuA4HPM5NMXycEylPoa82+qi/5Urw1BA2b1wJRwhTIzz0h
	 0TvrQtOhNn9GB3METpVOqYwzRWc2cK12Ycu76WqhTUzuPinok+9D2+6PCcNXo9/DPM
	 S184jtN12x+D+OgobOWkRGv3Vst+CSpyb7NmlF15hgCzvZkSh6QbSkhAquBOvUqQiA
	 gLb3zmEUEiiOU+tMf58qF7krlnFKhKJhgQtAiQxk20jvtMlM1OWhRhj75I3j1Snwlp
	 WIGEJ+bqmY/qQ==
Date: Tue, 15 Dec 2026 07:42:36 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: chleroy@kernel.org, catalin.marinas@arm.com, sshegde@linux.ibm.com,
	akpm@linux-foundation.org, shradhagupta@linux.microsoft.com,
	sohammetha01@gmail.com, yeoreum.yun@arm.com, arnd@arndb.de,
	tzimmermann@suse.de, seanjc@google.com, bp@alien8.de,
	piliu@redhat.com, mpilaniy@redhat.com, pjw@kernel.org,
	me@linux.beauty, linuxppc-dev@lists.ozlabs.org, kas@kernel.org,
	linux-kernel@vger.kernel.org, npiggin@gmail.com, tglx@kernel.org,
	dave.hansen@linux.intel.com, gaohan@iscas.ac.cn, alex@ghiti.fr,
	thuth@redhat.com, rppt@kernel.org, kernel@xen0n.name,
	palmer@dabbelt.com, leitao@debian.org, guoren@kernel.org,
	sourabhjain@linux.ibm.com, maddy@linux.ibm.com,
	mclapinski@google.com, will@kernel.org, tangyouling@kylinos.cn,
	graf@amazon.com, devicetree@vger.kernel.org, Yeking@red54.com,
	blum@kernel.org, pasha.tatashin@soleen.com, mhklinux@outlook.com,
	x86@kernel.org, ben@cressey.dev, loongarch@lists.linux.dev,
	ebiggers@kernel.org, baoquan.he@linux.dev, coiby.xu@gmail.com,
	chenhuacai@kernel.org, linux-arm-kernel@lists.infradead.org,
	kexec@lists.infradead.org, bradley.morgan@linux.dev,
	linux-riscv@lists.infradead.org, prudo@redhat.com,
	mpe@ellerman.id.au, rick.p.edgecombe@intel.com,
	ritesh.list@gmail.com, hpa@zytor.com, vishal.l.verma@intel.com,
	qirui.001@bytedance.com, hbathini@linux.ibm.com, mingo@redhat.com,
	saravanak@kernel.org, mark.rutland@arm.com, aou@eecs.berkeley.edu,
	pratyush@kernel.org, hui.wang@canonical.com,
	ionut.nechita@windriver.com, ardb@kernel.org
Subject: Re: [PATCH v9 02/11] kexec: Add helpers to load the elf core header,
 initrd and FDT
Message-ID: <179734215526.129132.92345955034163302.robh@kernel.org>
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 27 Nov 2026 18:09:16 +0800, Jinjie Ruan wrote:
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

Acked-by: Rob Herring (Arm) <robh@kernel.org>


