Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34652606A33B
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 14:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBedIzhu
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnQZD3Kfcz30WF;
	Mon, 14 Dec 2026 01:25:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797171908;
	cv=none; b=o0FkjSlCBc6WfO1YLX5fvQcCBf4W5/b/vKUUQSLuZgZ4krO716FvZYmf0C/BbGAurTU7gXGwovZPOTWT8HMB+gdINc6SCx+STi2Hk0NZogLh5KrbfSkWTaAw0hQVC8rFLCpuAkY0tj/3DYQcdyLNVOWoXE0ZC9tgOfrYdOduPf0+Psj1W4UqlIjT/b+HcH2lM3YiWU5U3Qu7P6YwFkvNoHf5zaT8HiI4duw+fUzgVxzaJdPsSgz/MnpEnG+jlZo8wpwUadYs9VdCy9xAaSYgGdWnpb/GuuWF9obGZn9hjOSTd0Y50WMbiUpm+xjdGWeVxLceL5CBpGKclpWT+3FDew==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797171908; c=relaxed/relaxed;
	bh=kCwkfbnekfZDn0CIdNb/dRjCfaVblnqSeXIjF7V8Yqc=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=DlxtPftTadZ//jgfKuv7pjX5IB+HosBh5Beq0vksa6Uhd8PFuynK5YUk0TpYv2y0S0friaUquDphpDSztYHAFbgRDLE6D1p2NWNPd6JxfbUPj4Jo72cnCC8otWIYpjy6IScUpBeYla5i88EmmCCVy7c48YclfeTL/NzDCfE/eKG1DzTid5fNwtD0LsF+pFh+pt5XIVBtu5mPzpu6Vsj5uWloD6QQ9oU8Oxd7k5tizd1GD1qYliwiqVTyhOPoAvwvjIGYUUpIw/P1wO3VsIeQbOhFQ8//yyTvwQb3KwDhqpRxe3916x3iHDS7VgXlD0pK2ikfABbqBzfYHLW804H2Dg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBedIzhu; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=rppt@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBedIzhu;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=rppt@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnQZC2FTKz30Qv
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 01:25:07 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9650161237;
	Sun, 13 Dec 2026 14:25:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15DBD1F00936;
	Sun, 13 Dec 2026 14:24:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797171903;
	bh=kCwkfbnekfZDn0CIdNb/dRjCfaVblnqSeXIjF7V8Yqc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=BBedIzhuDHf/5xX3Cxpe4r0UjRwBTnS+aHQ1J3jhZszVpBNgs1TvuSwkEwu0tsldI
	 HqwsUekx/dk3zF8dm5Gh+o39xal8X1R+eDeczJhO7GMtSpjRyj01EOVLaIGXiD+NOp
	 A74IcRVmqywSZaHOpyhmB7lSm80N2ApfBgekEGkSV3+DVP7MptCII1B+hMrqNwWCZM
	 GeZx/hl5f6iw/QKxV1tYZRht2rpoepnEG0D9hw+RVBPDvnauQfmFUQUEXHvm7J4vqb
	 W5n+vGf91GI8FXhmxVQbiotKfJcMr5F6g8VyF8VBbQSck+HycaMfxMEdEnYK1RwEno
	 LLkAR3rvsr8kA==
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
Subject: Re: [PATCH v9 00/11] kexec: Rework segment loading and fix CMA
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
In-Reply-To: <20261127100925.3019877-1-ruanjinjie@huawei.com>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
Date: Sun, 13 Dec 2026 16:24:44 +0200
Message-Id: <179717188470.3624414.12619726060857444333.b4-review@b4>
X-Mailer: b4 0.16.1-dev
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jinjie,

> ARM64, LoongArch, RISC-V, x86 and Powerpc build the elf core header
> and place it together with the initrd and the DTB with almost identical
> code.
> 
> This series reworks that path into common helpers that the architectures
> reuse, and fixes the CMA page and elf core header leaks in the arm64
> and LoongArch placement retry loops.
> 
> The patch organization is as follows:
> 
> - Patch 1 moves the release of the elf core header into the generic
>   post-load cleanup, so that the architectures no longer free it
>   themselves.
> 
> - Patch 2 adds the common helpers for reuse.
> 
> - Patches 3-7 convert arm64, LoongArch, RISC-V, X86 and Powerpc to
>   reuse the common helpers
> 
> - Patches 8-11 fix the CMA pages leaked by the retry loops and
>   the loop that makes no progress
> 
> Tested with kexec_file_load() on arm64, LoongArch, RISC-V, X86 and
> Powerpc under QEMU, including the CMA retry paths, loading a crash
> kernel and booting the second kernel, with the agent help.
> 
> This series is also available at:
>         https://github.com/ruanjinjie-eng/linux/tree/kexec_rework_cma_bugfx_v9

I didn't dig into all the details yet, but the approach seems good to
me.

There are a few nits in some patches and they are still missing acks
from arch maintainers.

-- 
Sincerely yours,
Mike.


