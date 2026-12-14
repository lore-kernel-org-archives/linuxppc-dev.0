Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A4B606A68E
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 07:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Rrc76Vmh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnshb6CH4z2xnW;
	Mon, 14 Dec 2026 18:47:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797234431;
	cv=none; b=GPPSD9gdmExybCD+oTJQdwTyGdoeN7GWVxPNx5pVCVc/kF7oU0JOTeuMijJ1Jj0ZXH974jWOTR11qt0JN9VoJ6NCqe0hgo/L/LkgKKExtPaRv17DKbdeTyV39TbunjFroiiJFnT5UoR/7Mb3eLf69XCVNsTSW4cXAwbdzWuTaIyLy2dVTPTVuGlo5lQh6Ce0BueYqujLz8tiQoPDoEGZdwQ/jc18/Z3bHjc3eK7AFxUG9UMI2um1qwKD1kcNVmDRpQ6ymAap6UkcxDCxB3rP+dyrv1qO1xE2O30rc8RtasjzZ1mGTcDPtHqTqHMmf/S3L3FVEHl6PXDuQvi7nPN4Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797234431; c=relaxed/relaxed;
	bh=V6n7Ax5TFQwDipuRoK4hFmbWs+LdmGVxdbimFqntPC8=;
	h=Message-ID:Date:MIME-Version:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type; b=YpsUHvVl1blKRWpXDPOd8RRvkZHqYIEv5yIhj6UgJ/JsZCDSXDBut/dkyDLxbkhcfhkSOJtI8WHGe1SH9yIsiqHCi2WVpa31qD6RGGBmah5A9xFhZaTkNcifOg45Oqpgv/dP2mwykRcCRai0pdXO/Mc/fStJj6Mlt6bC5Y1PQ7jiZDw7Qar5IxiozhpEo40u+TCE3KKrW038wDcQi03z5AQXZ2a+SguLdtu1y8cwVLJxHt62Nb8kezqwNisrKpLGT2rDrmEBjgLBuSYD/GL2veQcSlU1GU3KsxTOicYTXpwsXPlAps4Dg+MBY9zGv3jXvYCvHWz/LqZycfdazltYJA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com; dkim=pass (1024-bit key; unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Rrc76Vmh; dkim-atps=neutral; spf=pass (client-ip=113.46.200.218; helo=canpmsgout03.his.huawei.com; envelope-from=ruanjinjie@huawei.com; receiver=lists.ozlabs.org) smtp.mailfrom=huawei.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Rrc76Vmh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=huawei.com (client-ip=113.46.200.218; helo=canpmsgout03.his.huawei.com; envelope-from=ruanjinjie@huawei.com; receiver=lists.ozlabs.org)
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnshZ4lrGz2xGg
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 18:47:10 +1100 (AEDT)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=V6n7Ax5TFQwDipuRoK4hFmbWs+LdmGVxdbimFqntPC8=;
	b=Rrc76VmhNO8GXzxZl6PM8B4TUpwyeBD/ClIUAohRt25kXbwsUCNVLpAX++L57Hk5wzK6zz3iH
	Zrvo+kFcy3toF9bE7ZxgPNSoZzBNkI0uadK1XivSZHnyA+5JaVXxdTztGEohK70loZ8SbJKV8QY
	BlBOpo3qHfmznXjyilCNpYk=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jnsfb3NnDzpSvl;
	Mon, 14 Dec 2026 15:45:27 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 82C1E4057D;
	Mon, 14 Dec 2026 15:47:03 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 15:46:59 +0800
Message-ID: <e49c49f1-c63d-4c93-b19f-5a93e96b7b45@huawei.com>
Date: Mon, 14 Dec 2026 15:46:58 +0800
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
Subject: Re: [PATCH v9 00/11] kexec: Rework segment loading and fix CMA
 retries
To: Mike Rapoport <rppt@kernel.org>
CC: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<chenhuacai@kernel.org>, <kernel@xen0n.name>, <maddy@linux.ibm.com>,
	<mpe@ellerman.id.au>, <npiggin@gmail.com>, <chleroy@kernel.org>,
	<ritesh.list@gmail.com>, <sshegde@linux.ibm.com>, <pjw@kernel.org>,
	<palmer@dabbelt.com>, <aou@eecs.berkeley.edu>, <alex@ghiti.fr>,
	<tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <hpa@zytor.com>, <robh@kernel.org>,
	<saravanak@kernel.org>, <akpm@linux-foundation.org>, <baoquan.he@linux.dev>,
	<pasha.tatashin@soleen.com>, <pratyush@kernel.org>, <ben@cressey.dev>,
	<leitao@debian.org>, <mpilaniy@redhat.com>, <yeoreum.yun@arm.com>,
	<coiby.xu@gmail.com>, <Yeking@Red54.com>, <prudo@redhat.com>,
	<bradley.morgan@linux.dev>, <sourabhjain@linux.ibm.com>, <blum@kernel.org>,
	<hbathini@linux.ibm.com>, <qirui.001@bytedance.com>,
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
 <179717188470.3624414.12619726060857444333.b4-review@b4>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <179717188470.3624414.12619726060857444333.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/13 22:24, Mike Rapoport 写道:
> Hi Jinjie,

Hi Mike,

> 
>> ARM64, LoongArch, RISC-V, x86 and Powerpc build the elf core header
>> and place it together with the initrd and the DTB with almost identical
>> code.
>>
>> This series reworks that path into common helpers that the architectures
>> reuse, and fixes the CMA page and elf core header leaks in the arm64
>> and LoongArch placement retry loops.
>>
>> The patch organization is as follows:
>>
>> - Patch 1 moves the release of the elf core header into the generic
>>   post-load cleanup, so that the architectures no longer free it
>>   themselves.
>>
>> - Patch 2 adds the common helpers for reuse.
>>
>> - Patches 3-7 convert arm64, LoongArch, RISC-V, X86 and Powerpc to
>>   reuse the common helpers
>>
>> - Patches 8-11 fix the CMA pages leaked by the retry loops and
>>   the loop that makes no progress
>>
>> Tested with kexec_file_load() on arm64, LoongArch, RISC-V, X86 and
>> Powerpc under QEMU, including the CMA retry paths, loading a crash
>> kernel and booting the second kernel, with the agent help.
>>
>> This series is also available at:
>>         https://github.com/ruanjinjie-eng/linux/tree/kexec_rework_cma_bugfx_v9
> 
> I didn't dig into all the details yet, but the approach seems good to
> me.
> 
> There are a few nits in some patches and they are still missing acks
> from arch maintainers.

In my opinion, the main issue is the inaccurate bugfix no_cma comments.
The discussion in v8 has determined that the elf core header reservation
keeps in architecture (generalize it when do ARM64 crash hotplug). I
will chase the arch maintainer to give some acks.

Link: https://lore.kernel.org/all/awgmlnibFRpjgG2a@kernel.org/

Thanks,
Jinjie

> 


