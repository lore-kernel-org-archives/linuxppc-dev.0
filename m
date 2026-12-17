Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89791606A323
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 15:03:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VTewGGWa
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqvF70L1Vz3bmR;
	Fri, 18 Dec 2026 02:03:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797519834;
	cv=none; b=UNnb99Vi3/I+sNWu+IgTJ1r5iI1y45Xzw8nDX1e35CI+TgyBU8MScI6i/MuSF8HQh3GskBbnDK+hksjNkVgLUxiF2X64akomh33BpZgD4aMZXYUBnhgwcKZiVumVArcR7fe2WVTR4gcA2bh5ZDzPTcAcIsMox8MNvEuTBTiM6XPZYVRgQuFWMr1zQkT4C1z2xlb/SGLqbCXXnWr5+xZad66dToT13r/Lu3pe597iNCe9nqKnOCKxVu62M4vuC/glPwjKC2C3OPUYVt8xGXaw0jKETBUN61nc69S9qaqXEbYJzqJ2rMHTZ4DKxdFN1kt+Q8/PrJbPmRsMXQYaR6z4Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797519834; c=relaxed/relaxed;
	bh=nR3jETB78626sDVdBtDLGsbgcIO6nlIdiwmYBCrvGkc=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=ernilsi9rSMnDHCkcqr+a99Al2GdJFCNzQDoBGDOg3V1Jb7pQ6G2bX+gn+QWaQHlufGhwQlXGrWqZojsieHRsclnrkfSr73NA4rd+vfsNuQWQf/BgyMvvcyZejk8uxmn1bLZymxIPCjDHEKX/FmoGm5D1kU1lhaqR+Q+nvfJjb8TP1eMHx562JOZ9FW5XmmB5tuuaSIG6SvNg6by5aTMQLUA6JswQIA0o12UjnjNx4tbzkTgSO16tSg4Zvk+DDi0CvzJrXpKbzbXgYtCZdQAOs0PoDMVEdQxr3f13vi+aFCQWuAgSEBMQtMoLd/nMlR/lxzS9y4sevzTp6KeVqJK3A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com; dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VTewGGWa; dkim-atps=neutral; spf=pass (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=catalin.marinas@arm.com; receiver=lists.ozlabs.org) smtp.mailfrom=arm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VTewGGWa;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arm.com (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=catalin.marinas@arm.com; receiver=lists.ozlabs.org)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqvF45qt2z3bl5
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 02:03:51 +1100 (AEDT)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 64A7D1476;
	Thu, 17 Dec 2026 07:03:16 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C54DF3F632;
	Thu, 17 Dec 2026 07:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797519799; bh=VyKcN3Pxne+6vSJhF/BTdmsM4dbjycGFIR1ZTMDusHs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=VTewGGWaHS7j4zhKAlLWBdkCChnkMBHxsQA+kMkkj+hDnq2yzDwR56MVodgcEKJof
	 2vIXf1Qydtl1QuQuyxlecdkJKue0s68Z7eamq25WzNBGkhzWcGzBiulK1qHSt4pkl8
	 dxyshKVtyjvb9SfiBHjca3nJWNLPmMzB255Jw8i4=
Date: Thu, 17 Dec 2026 15:03:06 +0000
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
Subject: Re: [PATCH v9 03/11] arm64: kexec_file: Load the other segments with
 common helpers
Message-ID: <ayP5qrWsfi8zhCxs@arm.com>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-4-ruanjinjie@huawei.com>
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
In-Reply-To: <20261127100925.3019877-4-ruanjinjie@huawei.com>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 06:09:17PM +0800, Jinjie Ruan wrote:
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

IIUC with patch 3 there's no function change for arm64.

Acked-by: Catalin Marinas <catalin.marinas@arm.com>

