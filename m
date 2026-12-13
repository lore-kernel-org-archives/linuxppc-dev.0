Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 542C7606A32E
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 14:25:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fW6aaIUr
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnQZV0RxYz30WF;
	Mon, 14 Dec 2026 01:25:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797171922;
	cv=none; b=mTyUsYZKBKXnVUH4dZYJ8dG8QzHZkUBOB3MeyXkM1sEq3sx3Q3HoxAXsARbciVPdkr/n6wn3gmukslww0bytozivqOAzoMu8dgc/qCaFdebmRVNeAjQ20c2cPWjmyAcGFUJedGcfsHygYYy/wQHwuMIRbT/sZZP8U3m6or/saziGouI3zihsMnG9mzwKbp/ccjtvumx3j0q+IUArF3TADD1ZQOxOOVf9gLUNlLJuLo6eb3ptf9kDB17mp2vhCxyd7G3LPoAwsxE0H6SuUvi+cyCA5QJZOyvdACz3u1JohMewGRt80tn/siQYqNgBMBS+bffI6yVTWAERpoNmQBHP+A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797171922; c=relaxed/relaxed;
	bh=NvDu1zKo5mYx5D19vasXxG3kbNrjSlmW0TlRHsb7jOc=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=kfraceiLxTKi5IOXVTHfPWYrYqysh47znRqN8uZc/nneaTAoArX/rECi7KVrf3YbwxmI5PrVt1jldaC05HQoVtcKnEKtMJMvcNYvyOqAeE0gvgBHz9P8vpS+i75628J4/TByqRwZPI8pztLbafW/iOYTQVq9W++ARvwZR8YOi7lgYfYo07EQkCgVZHaj+j7LESKMfoqdw21IFGEfrT/38f8GfFrSmegXhaxMEuSj0KrEjdM6nemHjQgDRGB6UHG+jeYtiajJ8MadeJQZ+9b0qDXbyFHladSpRUkZN6KraXEVOOEN/qAVgzgd/O79yQ1CF+hYfnSdEcg+S9gnFELqrA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fW6aaIUr; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=rppt@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fW6aaIUr;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=rppt@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnQZT2bCpz30Qv
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 01:25:21 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 329EF61237;
	Sun, 13 Dec 2026 14:25:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB0581F01563;
	Sun, 13 Dec 2026 14:25:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797171918;
	bh=NvDu1zKo5mYx5D19vasXxG3kbNrjSlmW0TlRHsb7jOc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=fW6aaIUrlct98uI0UAuB+XonRxmVU7FB/RVFqmvQJ2O7OV4MkbasI2Uwidl9lDgT6
	 hlAVnKBSPhyD5ApNf1ATXyZJfVhvVTosQvE6IGAd+/N/A7XmmAC91lXvHed76TCcG5
	 ZUJUarK8DLvU//lxG1N8YOxDNU8grFQq6wtKhhI/dTW6TQRifccpP/l6vZ+lp4H5pB
	 L7hpCV6WgV1NLndFD+gZiiMcy3dDLE9Mmd+eVFiX1/+PcCPegKa1GuW/1jZHCaPFPP
	 L15DAJxgXCGTPf8ln7vilzsuPiyhn2jO/3+/JhFSYJkI0e9+U5+jexpG+8DLxtX4/S
	 QmPKr3fXhVIvw==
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
Subject: Re: [PATCH v9 01/11] kexec: Free the elf core header in
 kimage_file_post_load_cleanup()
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
In-Reply-To: <20261127100925.3019877-2-ruanjinjie@huawei.com>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-2-ruanjinjie@huawei.com>
Date: Sun, 13 Dec 2026 16:24:44 +0200
Message-Id: <179717188471.3624414.10153467225864447961.b4-review@b4>
X-Mailer: b4 0.16.1-dev
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 18:09:15 +0800, Jinjie Ruan <ruanjinjie@huawei.com> wrote:
> The elf core header buffer is generic state, but arm64, LoongArch,
> RISC-V, x86 and powerpc each free it in their post-load cleanup.  Move
> it into the generic cleanup, which also gives the loader a helper to
> release it on error.

Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

-- 
Sincerely yours,
Mike.


